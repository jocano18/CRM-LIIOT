import { useQuery } from '@tanstack/react-query'
import { getHealth } from '../services/health'

export function DashboardView() {
  const { data, isError } = useQuery({ queryKey: ['health'], queryFn: getHealth })
  return <p>API: {isError ? 'sin conexión' : (data?.status ?? '…')}</p>
}