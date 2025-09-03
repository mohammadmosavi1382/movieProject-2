import React from 'react'
import TestimonialCard from './components/TestimonialCard'

function App() {
  return (
    <main style={{ width: '100%', display: 'flex', justifyContent: 'center' }}>
      <TestimonialCard
        name="زهرا محمدی"
        city="تهران"
        title="تجربه‌ای بی‌نظیر در دنیای جواهرات"
        text="ویژه به جای خاصه! انگار وارد یه گالری هنری از طلا و جواهرات لوکس شدم. طراحی سایت عالیه و برندهای فوق‌العاده‌ای داره."
        rating={4}
      />
    </main>
  )
}

export default App
