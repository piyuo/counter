import { z } from 'zod'

const nonnegativeNumber = z.number().finite().nonnegative().max(Number.MAX_SAFE_INTEGER)
const nonnegativeInteger = nonnegativeNumber.int()
const roundedEvent = nonnegativeNumber
const areaName = z.string()

export const targetSchema = z.enum(['people', 'vehicle'])
export const areaSchema = z.object({
  areaId: nonnegativeInteger,
  areaName,
  passBy: roundedEvent,
  stagnant: roundedEvent,
  entry: roundedEvent,
  exit: roundedEvent,
  appear: roundedEvent,
  disappear: roundedEvent,
  occupancySampleCount: nonnegativeInteger,
  occupancySum: nonnegativeInteger,
  occupancySumSquares: nonnegativeInteger,
  occupancyMax: nonnegativeInteger,
  occupancyLast: nonnegativeInteger,
  dwellSampleCount: nonnegativeInteger,
  dwellSumSeconds: nonnegativeInteger,
  dwellMaxSeconds: nonnegativeInteger,
  dwellHistogram: z.array(nonnegativeInteger).length(8),
  presenceSampleCount: nonnegativeInteger,
  presenceSumSeconds: nonnegativeInteger,
}).superRefine((area, ctx) => {
  if (area.dwellHistogram.reduce((sum, count) => sum + count, 0) !== area.dwellSampleCount) {
    ctx.addIssue({ code: 'custom', path: ['dwellHistogram'], message: 'Bucket counts must sum to dwellSampleCount' })
  }
  if (area.areaId === 0 && (area.entry !== 0 || area.exit !== 0)) {
    ctx.addIssue({ code: 'custom', path: ['areaId'], message: 'Entire Scene has no entries or exits' })
  }
})

const daysInMonth = (year: number, month: number) => {
  const date = new Date(0)
  date.setUTCFullYear(year, month, 0)
  return date.getUTCDate()
}

export const observationSchema = z.object({
  target: targetSchema,
  granularity: z.literal('minutes5'),
  year: z.number().int().min(1).max(9999),
  month: z.number().int().min(1).max(12),
  day: z.number().int().min(1).max(31),
  hour: z.number().int().min(0).max(23),
  minute: z.number().int().min(0).max(55).multipleOf(5),
  confidenceSum: nonnegativeNumber,
  confidenceSampleCount: nonnegativeInteger,
  coveredSeconds: z.number().int().min(0).max(300),
  areas: z.array(areaSchema),
  frameCount: nonnegativeInteger,
  isWeekend: z.boolean().optional(),
}).superRefine((observation, ctx) => {
  if (observation.day > daysInMonth(observation.year, observation.month)) {
    ctx.addIssue({ code: 'custom', path: ['day'], message: 'Invalid calendar date' })
  }
  const ids = observation.areas.map((area) => area.areaId)
  if (!ids.includes(0) || new Set(ids).size !== ids.length) {
    ctx.addIssue({ code: 'custom', path: ['areas'], message: 'Include Global area 0 and use unique area IDs' })
  }
})

export function businessDate(o: { year: number; month: number; day: number }) {
  return [String(o.year).padStart(4, '0'), String(o.month).padStart(2, '0'), String(o.day).padStart(2, '0')].join('-')
}

export const uploadSchema = z.object({
  schema: z.literal(2),
  deviceId: z.string(),
  projectId: z.string().optional(),
  assignId: z.string().optional(),
  observations: z.array(observationSchema).max(1008),
}).superRefine(({ observations }, ctx) => {
  const first = observations[0]
  if (first && observations.some((observation) => businessDate(observation) !== businessDate(first))) {
    ctx.addIssue({ code: 'custom', path: ['observations'], message: 'Use one business date per upload' })
  }
})

// Ingress policy for current Counter installations, separate from the JSON field type.
export const deviceDirectoryKeySchema = z.string().length(36).regex(
  /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/,
)

export type Target = z.infer<typeof targetSchema>
export type AreaActivity = z.infer<typeof areaSchema>
export type Observation = z.infer<typeof observationSchema>
export type Upload = z.infer<typeof uploadSchema>

export type AggregateObservation = Omit<Observation, 'granularity'> & {
  granularity: 'hour' | 'day' | 'month' | 'year'
}

export type ResponseEnvelope = {
  v: 1
  ok: boolean
  error?: string
  data: null
}
