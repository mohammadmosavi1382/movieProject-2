import React from 'react'
import Rating from './Rating'

type TestimonialProps = {
  name: string
  city?: string
  title: string
  text: string
  rating?: number
  avatarUrl?: string
}

export function TestimonialCard({
  name,
  city,
  title,
  text,
  rating = 5,
  avatarUrl = 'https://i.pravatar.cc/80?img=1',
}: TestimonialProps) {
  return (
    <article className="testimonial-card" lang="fa">
      <div className="testimonial-top">
        <div className="testimonial-user">
          <img className="testimonial-avatar" alt={name} src={avatarUrl} />
          <div className="testimonial-user-meta">
            <div className="testimonial-name">{name}</div>
            {city ? <div className="testimonial-city">{city}</div> : null}
          </div>
        </div>
        <div className="testimonial-brand" aria-hidden>
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none">
            <circle cx="12" cy="12" r="10" stroke="#111827" strokeWidth="1.5" />
            <path d="M9 6v12" stroke="#ef4444" strokeWidth="1.5" />
            <path d="M15 6v12" stroke="#111827" strokeWidth="1.5" />
          </svg>
        </div>
      </div>
      <h3 className="testimonial-title">{title}</h3>
      <p className="testimonial-text">{text}</p>
      <Rating value={rating} />
    </article>
  )
}

export default TestimonialCard

