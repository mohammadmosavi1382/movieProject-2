import React from 'react'

type RatingProps = {
  value: number
  max?: number
  size?: number
  color?: string
  emptyColor?: string
  className?: string
  ariaLabel?: string
}

export function Rating({
  value,
  max = 5,
  size = 18,
  color = '#ef4444',
  emptyColor = '#d1d5db',
  className,
  ariaLabel = 'امتیاز',
}: RatingProps) {
  const safeValue = Math.max(0, Math.min(max, Math.round(value)))
  const stars = Array.from({ length: max }, (_, index) => index < safeValue)

  const starSvg = (filled: boolean, key: number) => (
    <svg
      key={key}
      className={`rating-star ${className ?? ''}`.trim()}
      width={size}
      height={size}
      viewBox="0 0 24 24"
      fill={filled ? color : emptyColor}
      aria-hidden="true"
      role="img"
    >
      <path d="M12 2.25l2.955 5.983 6.604.96-4.78 4.657 1.128 6.578L12 17.77l-5.907 3.158 1.128-6.578-4.78-4.657 6.604-.96L12 2.25z" />
    </svg>
  )

  return (
    <div className="testimonial-rating" aria-label={`${ariaLabel}: ${safeValue} از ${max}`}>
      {stars.map((filled, idx) => starSvg(filled, idx))}
    </div>
  )
}

export default Rating

