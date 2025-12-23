# Elsha Series Portfolio

A modern, responsive portfolio website built with Next.js, Tailwind CSS, and Motion (Framer Motion). This portfolio showcases my skills, projects, and professional experience as a software engineer.

## Live Demo

[View Portfolio](https://elshaseries.vercel.app)

## Features

- **Responsive Design** - Fully responsive on all devices (desktop, tablet, mobile)
- **Dark/Light Mode** - Toggle between dark and light themes
- **Multi-language Support** - Available in English and French
- **Smooth Animations** - Page transitions and UI animations using Motion
- **SEO Optimized** - Meta tags and structured data for better search visibility
- **Performance** - Optimized images and lazy loading

## Tech Stack

| Technology | Version | Description |
|------------|---------|-------------|
| [Next.js](https://nextjs.org/) | 15.x | React framework for production |
| [React](https://react.dev/) | 19.x | UI library |
| [Tailwind CSS](https://tailwindcss.com/) | 3.x | Utility-first CSS framework |
| [Motion](https://motion.dev/) | 12.x | Animation library (formerly Framer Motion) |
| [Vercel Analytics](https://vercel.com/analytics) | 1.x | Web analytics |

## Getting Started

### Prerequisites

- Node.js 18.x or higher
- Yarn or npm

### Installation

1. Clone the repository
```bash
git clone https://github.com/hydilois/elshaseries-portfolio.git
cd elshaseries-portfolio
```

2. Install dependencies
```bash
yarn install
# or
npm install
```

3. Run the development server
```bash
yarn dev
# or
npm run dev
```

4. Open [http://localhost:3000](http://localhost:3000) in your browser

### Build for Production

```bash
yarn build
yarn start
```

## Project Structure

```
src/
├── components/       # Reusable UI components
│   ├── AnimatedText.js
│   ├── Education.js
│   ├── Experience.js
│   ├── Footer.js
│   ├── HireMe.js
│   ├── Icons.js
│   ├── Layout.js
│   ├── LiIcon.js
│   ├── Logo.js
│   ├── NavBar.js
│   ├── Skills.js
│   ├── SwitchLanguage.js
│   └── TransitionEffect.js
├── contexts/         # React context providers
│   └── useLanguageContext.js
├── pages/            # Next.js pages
│   ├── _app.js
│   ├── _document.js
│   ├── index.js      # Home page
│   ├── about.js      # About page
│   ├── projects.js   # Projects page
│   └── blog.js       # Blog page
├── styles/           # Global styles
│   └── globals.css
└── translation.js    # i18n translations (EN/FR)
```

## Pages

| Page | Description |
|------|-------------|
| `/` | Home page with introduction and call-to-action |
| `/about` | Biography, skills, experience, and education |
| `/projects` | Portfolio of featured projects |
| `/blog` | Articles and blog posts |

## Customization

### Update Personal Information

Edit `src/translation.js` to update:
- Biography text
- Skills
- Experience details
- Education information

### Update Projects

Edit `src/pages/projects.js` to add or modify projects:
- Project titles and descriptions
- GitHub links
- Live demo links
- Project images

### Change Colors

Edit `tailwind.config.js` to customize the color scheme:
```javascript
colors: {
  dark: "#1b1b1b",
  light: "#f5f5f5",
  primary: "#B63E96",
  primaryDark: "#58E6D9",
}
```

## Resources

- Profile images created with [Fotor](https://www.fotor.com/)
- Fonts from [Google Fonts](https://fonts.google.com/)
- Icons from [Iconify](https://iconify.design/)
- Illustrations from [Lukasz Adam](https://lukaszadam.com/illustrations)

## Deployment

This project is optimized for deployment on [Vercel](https://vercel.com):

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/hydilois/elshaseries-portfolio)

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Hydil Aicard Sokeing**

- GitHub: [@hydilois](https://github.com/hydilois)
- LinkedIn: [Hydil Aicard Sokeing](https://www.linkedin.com/in/hydil-aicard-sokeing-b0b74310b/)
- Email: shydilaicard@gmail.com

---

Made with Next.js and Tailwind CSS
