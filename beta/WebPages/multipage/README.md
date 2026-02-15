# Ewego Multi-Page Website

A professional, fully responsive multi-page website for Ewego's sustainable EV logistics platform.

## 📁 File Structure

```
multipage/
├── index.html          # Home page with hero, stats, and overview
├── about.html          # About Us page with mission and values
├── solutions.html      # Comprehensive solutions catalog
├── impact.html         # Environmental impact & ESG metrics
├── testimonials.html   # Client testimonials & case studies
├── contact.html        # Contact forms, careers, driver partnership
├── styles.css          # Centralized stylesheet (all pages)
├── script.js           # JavaScript functionality (all pages)
└── README.md           # This file
```

## 🎨 Design Features

- **Consistent Navigation**: Fixed navbar with active page highlighting
- **Responsive Design**: Mobile-first approach with 3 breakpoints (1024px, 768px, 480px)
- **Smooth Animations**: Intersection Observer for scroll-triggered animations
- **Counter Animations**: Animated statistics on all pages
- **Green Theme**: ESG-focused color scheme (#059669, #10b981, #047857)
- **Modern Typography**: SF Pro Display for headings, Inter for body text

## 📄 Page Breakdown

### 1. **index.html** - Home Page
- Hero section with animated gradients
- Real-time animated counters (30M km, 30K deliveries, 907T CO₂)
- Impact bar with key metrics
- Quick overview cards
- Client logos showcase
- Call-to-action section

### 2. **about.html** - About Us
- Page hero with breadcrumb navigation
- Why Choose Us section (6 feature cards)
- Mission statement with statistics grid
- Values and company information
- CTA to solutions and contact

### 3. **solutions.html** - Solutions Catalog
- 6 detailed solution cards:
  - Smart Electric Vehicles
  - Reliable EV Drivers
  - Temperature-Controlled Delivery
  - Micro Storage Facilities
  - Technology & Analytics
  - Automated Alerts & Support
- How It Works (4-step process)
- Feature lists for each solution
- Deep-linking support (e.g., #smart-evs, #cold-chain)

### 4. **impact.html** - Environmental Impact
- Impact metrics dashboard (6 cards)
- Carbon calculator section with live stats
- ESG commitment breakdown (Environmental, Social, Governance)
- Interactive carbon savings calculator
- Real-time calculations based on user input

### 5. **testimonials.html** - Success Stories
- 6 client testimonials with avatars
- 3 detailed case studies:
  - Amazon India (E-Commerce)
  - Medlife (Pharma & Healthcare)
  - BigBasket (Food Delivery)
- Client logos grid (10+ brands)
- Quantified results for each case study

### 6. **contact.html** - Get Started
- 4 contact options:
  - Enterprise Solutions
  - Driver Partnership
  - Career Opportunities
  - Support Center
- Enterprise inquiry form (comprehensive)
- Driver benefits section
- Jobs grid (4 sample positions)
- Support options (phone, email, chat, help center)
- Contact information card with office details

## 🎯 Key Features

### Navigation
- Auto-highlighting of active page
- Smooth scroll to sections with offset for fixed navbar
- Mobile hamburger menu with slide-down animation
- Consistent across all pages

### Animations
- Counter animations on scroll (using Intersection Observer)
- Card hover effects (transform, box-shadow)
- Gradient background animations (floating orbs)
- Fade-in animations for cards on scroll
- Smooth transitions for all interactive elements

### Forms
- Enterprise contact form with validation
- Newsletter subscription option
- Dropdown selectors for industry and fleet size
- Textarea for detailed requirements
- Privacy policy acknowledgment

### Calculator (impact.html)
- Input: Daily deliveries and average distance
- Output: Annual CO₂ saved, trees equivalent, fuel cost saved
- Real-time calculations
- Visual results grid

## 🚀 Usage Instructions

### Opening the Website
1. Navigate to the `/multipage/` folder
2. Open `index.html` in your browser
3. Or use Live Server in VS Code for hot reload

### Customization

**Colors** (in `styles.css`):
```css
:root {
    --primary: #059669;          /* Main green */
    --primary-light: #10b981;    /* Light green */
    --primary-dark: #047857;     /* Dark green */
    --secondary: #0f172a;        /* Navy */
    --accent: #8b5cf6;           /* Purple */
    --orange: #f97316;           /* Orange */
}
```

**Content Updates**:
- Replace placeholder client logos with actual images
- Update contact information in `contact.html`
- Modify statistics in counter animations
- Add real testimonial content
- Update job listings in careers section

**Images**:
- Replace emoji icons with SVG or PNG images
- Add real vehicle photos
- Include team photos for testimonials
- Add brand logos in clients section

## 📱 Responsive Breakpoints

- **Desktop**: 1024px and above (full layout)
- **Tablet**: 768px - 1024px (adjusted grid, smaller fonts)
- **Mobile**: 480px - 768px (single column, stacked navigation)
- **Small Mobile**: Below 480px (optimized for iPhone SE, older devices)

## 🔧 Dependencies

**None!** This is a zero-dependency website using:
- Vanilla JavaScript (no jQuery)
- Pure CSS3 (no preprocessors)
- HTML5 semantic markup
- Modern browser APIs (Intersection Observer, CSS Grid, Flexbox)

## 🌐 Browser Support

- Chrome 90+ ✅
- Firefox 88+ ✅
- Safari 14+ ✅
- Edge 90+ ✅
- Mobile browsers (iOS Safari, Chrome Mobile) ✅

## 📊 Performance Optimizations

- Minimal JavaScript (< 5KB)
- CSS Grid & Flexbox for layouts (no frameworks)
- Intersection Observer for efficient scroll animations
- Smooth scrolling with `scroll-behavior: smooth`
- Optimized animations using `transform` and `opacity`

## 🎨 Design System

**Typography Scale**:
- H1: 4.5rem (hero), 3.5rem (pages)
- H2: 3.5rem
- H3: 1.75rem
- Body: 1rem (16px base)

**Spacing Scale**:
- Section padding: 7rem vertical
- Card padding: 3rem
- Gap between cards: 2.5rem

**Border Radius**:
- Cards: 20px
- Buttons: 12px
- Input fields: 10px
- Badges: 25px

## 🔗 Internal Linking

All pages link to each other through:
- Main navigation (top navbar)
- Footer links (bottom of each page)
- In-page CTAs (call-to-action buttons)
- Breadcrumb navigation (page hero sections)

**Deep Links** (solutions.html):
- `solutions.html#smart-evs`
- `solutions.html#drivers`
- `solutions.html#cold-chain`
- `solutions.html#storage`
- `solutions.html#analytics`
- `solutions.html#support`

## 📞 Contact Information

Update these in `contact.html`:
- Phone: +91 124 4567890
- Email: sales@ewego.in, support@ewego.in
- Address: Sector 18, Gurugram, Haryana 122015
- Business Hours: Mon-Sat 9:00 AM - 6:00 PM

## 🚀 Next Steps

1. **Content**: Replace placeholder text with actual company information
2. **Images**: Add real photos, logos, and graphics
3. **Integration**: Connect forms to backend API or email service
4. **Analytics**: Add Google Analytics or similar tracking
5. **SEO**: Optimize meta tags, add sitemap.xml, robots.txt
6. **Testing**: Test on real devices (iOS, Android)
7. **Deployment**: Host on web server or CDN

## 📝 License

© 2026 Ewego Green Logistics Pvt. Ltd. All rights reserved.

---

**Built with ❤️ for a sustainable future** 🌱
