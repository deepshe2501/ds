/*
Deepak_WealthSite.jsx
Single-file React component (default export) for a personal Wealth Management & Retirement website.

Usage:
1. Create a new Vite React project or create-react-app.
   - Vite (recommended):
     npm create vite@latest my-site -- --template react
     cd my-site
     npm install
2. Install and configure Tailwind CSS following Tailwind docs for Vite / CRA.
3. Replace src/App.jsx with this file content (or import this component from App.jsx).
4. Start dev server: npm run dev (Vite) or npm start (CRA)

Notes:
- This is a single-file starter. It uses Tailwind utility classes. No external UI lib is required.
- The contact form is client-side only (mailto). For production, connect to an API or use a service like Formspree.
- Replace placeholder text, images, and links with your real content.
*/

import React, { useState } from "react";

const stats = [
  { label: "Years Experience", value: "10+" },
  { label: "AUM Managed", value: "₹300 Cr" },
  { label: "Happy Clients", value: "120+" },
];

const services = [
  {
    title: "Retirement Planning",
    desc: "Personalized retirement roadmaps — tax-aware, goal-based, and aligned to your lifestyle.",
  },
  {
    title: "Wealth Management",
    desc: "Active portfolio construction, rebalancing and risk management for professionals.",
  },
  {
    title: "Tax & Compliance",
    desc: "GST / TDS aware strategies and reporting support for investor portfolios and businesses.",
  },
  {
    title: "Financial Modeling",
    desc: "Scenario-driven cashflow and forecasting models for long-term planning and valuations.",
  },
];

export default function WealthSite() {
  const [query, setQuery] = useState({ name: "", email: "", message: "" });
  const [sent, setSent] = useState(false);

  function handleChange(e) {
    setQuery((s) => ({ ...s, [e.target.name]: e.target.value }));
  }

  function handleSubmit(e) {
    e.preventDefault();
    // Client-side demo only. For production, send to API.
    const mailto = `mailto:deepak@example.com?subject=Website%20Inquiry%20from%20${encodeURIComponent(
      query.name || "Visitor"
    )}&body=${encodeURIComponent(query.message + "\n\nEmail: " + query.email)}`;
    window.location.href = mailto;
    setSent(true);
    setTimeout(() => setSent(false), 3000);
  }

  return (
    <div className="min-h-screen bg-gray-50 text-gray-900">
      {/* Header */}
      <header className="bg-white shadow-sm sticky top-0 z-30">
        <div className="max-w-6xl mx-auto px-6 py-4 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-full bg-gradient-to-br from-green-500 to-blue-600 flex items-center justify-center text-white font-bold">DS</div>
            <div>
              <h1 className="text-lg font-semibold">Deepak Sharma Wealth</h1>
              <p className="text-xs text-gray-500">Wealth management & retirement planning for professionals</p>
            </div>
          </div>
          <nav className="hidden md:flex gap-6 items-center text-sm">
            <a href="#home" className="hover:text-blue-600">Home</a>
            <a href="#about" className="hover:text-blue-600">About</a>
            <a href="#services" className="hover:text-blue-600">Services</a>
            <a href="#insights" className="hover:text-blue-600">Insights</a>
            <a href="#contact" className="hover:text-blue-600">Contact</a>
            <a href="https://www.linkedin.com/in/deepak-sharma-a26a84166" target="_blank" rel="noreferrer" className="px-3 py-2 bg-blue-600 text-white rounded-md text-sm">LinkedIn</a>
          </nav>
          <div className="md:hidden">
            <MobileMenu />
          </div>
        </div>
      </header>

      {/* Hero */}
      <main id="home" className="max-w-6xl mx-auto px-6 py-12">
        <section className="grid md:grid-cols-2 gap-8 items-center">
          <div>
            <h2 className="text-3xl md:text-4xl font-extrabold leading-tight">Grow your wealth. Secure your retirement.</h2>
            <p className="mt-4 text-gray-600">I help professionals design disciplined investment plans and retirement roadmaps tailored to income, risk tolerance and tax goals. Finance should be clear — not confusing.</p>

            <div className="mt-6 flex gap-3">
              <a href="#contact" className="px-5 py-3 bg-green-600 text-white rounded-md shadow">Book a Consultation</a>
              <a href="#insights" className="px-5 py-3 border rounded-md">Read Insights</a>
            </div>

            <div className="mt-8 grid grid-cols-3 gap-4">
              {stats.map((s) => (
                <div key={s.label} className="bg-white rounded-lg p-4 shadow-sm">
                  <div className="text-sm text-gray-500">{s.label}</div>
                  <div className="text-xl font-bold mt-1">{s.value}</div>
                </div>
              ))}
            </div>
          </div>

          <div className="bg-white rounded-xl shadow-lg p-6">
            <h3 className="font-semibold">Snapshot Portfolio (example)</h3>
            <PortfolioChart />
            <ul className="mt-4 text-sm text-gray-600 space-y-2">
              <li>• Conservative: 40% Debt / 60% Equity — goal: capital preservation + growth</li>
              <li>• Aggressive: 15% Debt / 85% Equity — goal: high long-term growth</li>
              <li>• Tax-efficient: Use of tax-advantaged instruments and harvesting losses where appropriate</li>
            </ul>
          </div>
        </section>

        {/* About */}
        <section id="about" className="mt-16 bg-gradient-to-r from-white to-gray-50 p-6 rounded-xl">
          <div className="md:flex gap-8 items-center">
            <div className="md:w-1/3">
              <img src="https://images.unsplash.com/photo-1544723795-3fb6469f5b39?q=80&w=800&auto=format&fit=crop&ixlib=rb-4.0.3&s=9a3f1b3e0b5f2b1a1b8f7c8b2d1e1f2c" alt="Deepak" className="rounded-lg shadow" />
            </div>
            <div className="md:flex-1">
              <h3 className="text-2xl font-semibold">About Deepak</h3>
              <p className="mt-3 text-gray-600">I am an accounting professional with 10+ years of experience in managing corporate finances, GST compliance and financial reporting. Since 2017 I have focused on building tailored investment strategies for salaried professionals and business owners.
              </p>
              <ul className="mt-4 grid sm:grid-cols-2 gap-2 text-sm text-gray-700">
                <li>• 10 years in Accounting & Finance</li>
                <li>• Experience with GST, TDS, and financial modelling</li>
                <li>• Focus: Retirement planning for professionals</li>
                <li>• Based in Kashipur, India</li>
              </ul>

              <div className="mt-4">
                <a href="#services" className="inline-block px-4 py-2 border rounded-md">Explore Services</a>
              </div>
            </div>
          </div>
        </section>

        {/* Services */}
        <section id="services" className="mt-12">
          <h3 className="text-xl font-semibold">Services</h3>
          <p className="text-gray-600 mt-2">Customized offerings for investors — whether you are building retirement corpus or managing existing wealth.</p>

          <div className="mt-6 grid md:grid-cols-2 lg:grid-cols-4 gap-6">
            {services.map((s) => (
              <div key={s.title} className="bg-white rounded-lg p-5 shadow-sm">
                <h4 className="font-semibold">{s.title}</h4>
                <p className="mt-2 text-sm text-gray-600">{s.desc}</p>
                <a href="#contact" className="mt-4 inline-block text-sm text-blue-600">Get in touch →</a>
              </div>
            ))}
          </div>
        </section>

        {/* Insights */}
        <section id="insights" className="mt-12">
          <h3 className="text-xl font-semibold">Latest Insights</h3>
          <p className="text-gray-600 mt-2">Short, actionable notes to help you manage portfolios and plan retirement.</p>

          <div className="mt-6 grid md:grid-cols-3 gap-6">
            <ArticleCard title="Why start retirement planning at 30" date="Oct 2025" excerpt="Small, regular investments with compounding beat timing the market." />
            <ArticleCard title="Tax-efficient equity strategies" date="Sep 2025" excerpt="How to structure investments to reduce taxable events and increase post-tax returns." />
            <ArticleCard title="Rebalancing: When & Why" date="Aug 2025" excerpt="A simple calendar + threshold approach to keep your risk where it belongs." />
          </div>
        </section>

        {/* Testimonials + CTA */}
        <section className="mt-12 bg-white rounded-lg p-6 shadow-sm">
          <div className="md:flex justify-between items-center">
            <div>
              <h3 className="text-lg font-semibold">What clients say</h3>
              <p className="text-gray-600 mt-2">"Deepak helped me build a retirement plan I actually understand." — Satisfied Client</p>
            </div>
            <div>
              <a href="#contact" className="px-4 py-2 bg-blue-600 text-white rounded-md">Start a Conversation</a>
            </div>
          </div>
        </section>

        {/* Contact */}
        <section id="contact" className="mt-12">
          <h3 className="text-xl font-semibold">Contact</h3>
          <p className="text-gray-600 mt-2">Ready to plan your financial future? Send a short note or book a consultation.</p>

          <div className="mt-6 grid md:grid-cols-2 gap-6">
            <div className="bg-white rounded-lg p-6 shadow-sm">
              <h4 className="font-semibold">Book a 30-min Consultation</h4>
              <p className="text-sm text-gray-600 mt-2">I offer an initial consultation to understand goals and create a starter plan.</p>

              <form onSubmit={handleSubmit} className="mt-4 space-y-3">
                <input name="name" value={query.name} onChange={handleChange} placeholder="Your name" className="w-full p-3 border rounded-md" />
                <input name="email" value={query.email} onChange={handleChange} placeholder="Email" className="w-full p-3 border rounded-md" />
                <textarea name="message" value={query.message} onChange={handleChange} placeholder="Tell me about your goals" className="w-full p-3 border rounded-md h-28" />
                <div className="flex gap-3">
                  <button type="submit" className="px-4 py-2 bg-green-600 text-white rounded-md">Send</button>
                  <a href="https://wa.me/91XXXXXXXXXX" target="_blank" rel="noreferrer" className="px-4 py-2 border rounded-md">WhatsApp</a>
                </div>
                {sent && <div className="text-sm text-green-600">Opening mail client...</div>}
              </form>
            </div>

            <div className="bg-white rounded-lg p-6 shadow-sm">
              <h4 className="font-semibold">Other ways to connect</h4>
              <ul className="mt-3 text-sm text-gray-700 space-y-2">
                <li>• Email: deepak@example.com</li>
                <li>• LinkedIn: /in/deepak-sharma-a26a84166</li>
                <li>• Location: Kashipur, India</li>
              </ul>

              <div className="mt-6">
                <h5 className="font-medium">Free resources</h5>
                <p className="text-sm text-gray-600 mt-2">Sign up for a monthly newsletter with simple investing tips (coming soon).</p>
              </div>
            </div>
          </div>
        </section>

        <Footer />
      </main>
    </div>
  );
}

function Footer() {
  return (
    <footer className="mt-12 bg-white border-t">
      <div className="max-w-6xl mx-auto px-6 py-6 text-sm text-gray-600 flex flex-col md:flex-row justify-between items-center">
        <div>© {new Date().getFullYear()} Deepak Sharma. All rights reserved.</div>
        <div className="mt-3 md:mt-0">Built with care · Privacy · Terms</div>
      </div>
    </footer>
  );
}

function MobileMenu() {
  const [open, setOpen] = useState(false);
  return (
    <div className="relative">
      <button onClick={() => setOpen(!open)} className="p-2 border rounded-md">Menu</button>
      {open && (
        <div className="absolute right-0 mt-2 w-48 bg-white border rounded-md shadow p-3">
          <a href="#home" className="block py-1">Home</a>
          <a href="#about" className="block py-1">About</a>
          <a href="#services" className="block py-1">Services</a>
          <a href="#insights" className="block py-1">Insights</a>
          <a href="#contact" className="block py-1">Contact</a>
        </div>
      )}
    </div>
  );
}

function PortfolioChart() {
  // Simple SVG donut chart for demonstration - no external library
  const segments = [55, 25, 20];
  const colors = ["#10B981", "#3B82F6", "#F59E0B"];
  const radius = 60;
  const circumference = 2 * Math.PI * radius;
  let acc = 0;
  return (
    <div className="flex items-center gap-4 mt-4">
      <svg width="150" height="150" viewBox="0 0 150 150">
        <g transform="translate(75,75)">
          {segments.map((s, i) => {
            const len = (s / 100) * circumference;
            const dash = `${len} ${circumference - len}`;
            const rot = (acc / 100) * 360;
            acc += s;
            return (
              <circle
                key={i}
                r={radius}
                cx={0}
                cy={0}
                fill="transparent"
                stroke={colors[i]}
                strokeWidth={18}
                strokeDasharray={dash}
                transform={`rotate(${rot})`}
                strokeLinecap="butt"
              />
            );
          })}
        </g>
      </svg>
      <div>
        <div className="text-sm text-gray-600">Allocation</div>
        <div className="text-sm mt-2">
          <div>Equity — 55%</div>
          <div>Debt — 25%</div>
          <div>Others — 20%</div>
        </div>
      </div>
    </div>
  );
}

function ArticleCard({ title, date, excerpt }) {
  return (
    <article className="bg-white rounded-lg p-4 shadow-sm">
      <div className="text-xs text-gray-500">{date}</div>
      <h4 className="font-semibold mt-2">{title}</h4>
      <p className="text-sm text-gray-600 mt-2">{excerpt}</p>
      <a className="text-sm mt-3 inline-block text-blue-600" href="#">Read more →</a>
    </article>
  );
}
