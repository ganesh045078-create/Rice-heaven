# Rice Haven - Premium Quality Rice E-Commerce Platform

A modern, full-featured e-commerce platform for selling premium quality rice varieties. Built with React, TypeScript, Vite, and Supabase.

## Architecture

This application uses a **single-domain architecture** with role-based access:
- **Customer Site** (`ricehaven.com`): Customer-facing e-commerce website
- **Admin Panel** (`ricehaven.com/admin`): Administrative panel accessible via dedicated login

## Features

- 🛒 **E-Commerce Functionality**: Complete online store with product catalog, shopping cart, and checkout
- 👤 **User Authentication**: Secure user registration and login with Supabase Auth
- 📊 **Admin Dashboard**: Dedicated admin panel with role-based access control
- 🎨 **Modern UI**: Beautiful, responsive design using shadcn/ui and Tailwind CSS
- 📱 **Mobile-First**: Fully responsive design that works on all devices
- 🔄 **Real-time Updates**: Live updates for admin changes reflected immediately on the frontend
- 🛡️ **Secure**: Row Level Security (RLS) policies and role-based access control

## Tech Stack

- **Frontend**: React 18, TypeScript, Vite
- **UI Library**: shadcn/ui, Tailwind CSS, Framer Motion
- **Backend**: Supabase (PostgreSQL, Auth, Storage)
- **State Management**: React Context, React Query
- **Routing**: React Router DOM
- **Forms**: React Hook Form, Zod validation
- **Icons**: Lucide React

## Getting Started

### Prerequisites

- Node.js 18+ and npm
- Supabase account and project

### Installation

1. **Clone the repository**
   ```bash
   git clone <YOUR_GIT_URL>
   cd rice-haven
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Environment Setup**
   - Copy `.env.example` to `.env.local`
   - Add your Supabase project URL and anon key

4. **Database Setup**
   - Run the migrations in `supabase/migrations/` in your Supabase dashboard
   - This creates all necessary tables and RLS policies

5. **Admin Setup**
   - Create an admin account by signing up with email: `admin@ricehaven.com`
   - Run the admin setup migration: `supabase db push` (or run the SQL in `create-admin.sql`)
   - Access admin panel at `/admin/login` with admin credentials

6. **Domain Configuration**
   - Deploy build to your domain (e.g., `ricehaven.com`)
   - Admin panel accessible at `yourdomain.com/admin`

7. **Start the development server**
   ```bash
   npm run dev
   ```

8. **Open your browser**
   - **Main Site**: http://localhost:8080
   - **Admin Login**: http://localhost:8080/admin/login

   **Note**: Admin access requires the 'admin' role in the user_roles table. Only authorized admin users can access the admin panel.

## Available Scripts

- `npm run dev` - Start development server (port 8080)
- `npm run build` - Build for production
- `npm run build:dev` - Build for development
- `npm run lint` - Run ESLint
- `npm run preview` - Preview production build
- `npm run test` - Run tests
- `npm run test:watch` - Run tests in watch mode

## Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── home/           # Homepage sections
│   ├── layout/         # Layout components
│   ├── products/       # Product-related components
│   └── ui/             # shadcn/ui components
├── contexts/           # React contexts for state management
├── hooks/              # Custom React hooks
├── integrations/       # External service integrations
├── lib/                # Utility functions and helpers
├── pages/              # Page components
│   └── admin/          # Admin panel pages
├── types/              # TypeScript type definitions
└── utils/              # Utility functions
```

## Development Workflow

### Running Both Domains Simultaneously

Since the application uses separate domains for admin and user interfaces, you'll need to run both development servers:

#### Step-by-Step Instructions (Cross-Platform):

1. **Open two terminal/command prompt windows** in your project directory

2. **Terminal 1 - User Domain:**
   ```bash
   npm run dev
   ```
   - **Runs on**: http://localhost:8080 (or next available port)
   - **Purpose**: Customer-facing e-commerce website
   - **Simulates**: ricehaven.com

3. **Access the application:**
   - **Main Site**: http://localhost:8080 (or next available port)
   - **Admin Login**: http://localhost:8080/admin/login
   - **Admin Dashboard**: http://localhost:8080/admin/dashboard

### Testing Admin Access

1. Navigate to the admin login page: http://localhost:8080/admin/login
2. Sign in with admin credentials (email with 'admin' role in user_roles table)
3. You should be redirected to the admin dashboard: http://localhost:8080/admin/dashboard
4. All admin functionality is accessible under the `/admin/*` routes

### Troubleshooting

- **Port conflicts**: If port 8080 is busy, Vite will automatically use the next available port (check terminal output)
- **Admin access denied**: Make sure the user has 'admin' role in the user_roles table (check Supabase dashboard)
- **Login issues**: Verify the admin user exists and has the correct role assigned
- **Changes not reflecting**: Check that the server is running and you've saved your changes
- **Path issues**: Use forward slashes `/` in paths, or use `cd /e/WRC-TRADERS/rice-haven` in Git Bash

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests and linting
5. Submit a pull request

## License

This project is private and proprietary.
- Edit files directly within the Codespace and commit and push your changes once you're done.

## What technologies are used for this project?

This project is built with:

- Vite
- TypeScript
- React
- shadcn-ui
- Tailwind CSS

