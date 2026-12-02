import { api } from '@/services/api'

export const getHealth = () => api<{ status: string }>('/health')