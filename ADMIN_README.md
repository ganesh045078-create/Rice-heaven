# Rice Haven Admin Panel

A comprehensive admin panel for the Rice Haven e-commerce platform, built with React, TypeScript, and Supabase.

## Features

### 🏠 Dashboard
- Real-time statistics overview
- Recent orders and customer activity
- Key performance indicators (KPIs)
- Revenue and order tracking

### 👥 Customer Management
- View all registered customers
- Customer profile details
- Account status management (active/blocked)
- Search and filter functionality

### 📦 Product Management
- Complete CRUD operations for products
- Product categories and inventory
- Image upload and management
- Stock level monitoring

### 🛒 Order Management
- Order status tracking and updates
- Order details and customer information
- Payment status monitoring
- Order history and analytics

### 💳 Payment Management
- Payment transaction tracking
- Refund processing capabilities
- Payment method management
- Transaction status updates

### 📝 Content Management
- Dynamic website content editing
- Hero banners and promotional content
- Footer and policy page management
- Real-time content updates

### 📊 Analytics
- Revenue and sales analytics
- Customer behavior insights
- Product performance metrics
- Monthly trend analysis

## Technical Stack

- **Frontend**: React 18 + TypeScript + Vite
- **UI Components**: shadcn/ui + Tailwind CSS
- **Database**: Supabase PostgreSQL
- **Authentication**: Supabase Auth with RLS policies
- **State Management**: React Context + React Query
- **Routing**: React Router DOM

## Getting Started

### Prerequisites
- Node.js 18+
- npm or bun
- Supabase account and project

### Installation

1. Clone the repository
2. Install dependencies:
   ```bash
   npm install
   ```

3. Set up environment variables in `.env.local`:
   ```env
   VITE_SUPABASE_URL=your_supabase_url
   VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

4. Start the development server:
   ```bash
   npm run dev
   ```

5. Navigate to `http://localhost:8084/admin` to access the admin panel

### Admin Access

To access the admin panel, users need to be authenticated and have admin role permissions. The admin layout includes role-based access control checks.

## Project Structure

```
src/
├── pages/admin/
│   ├── AdminLayout.tsx          # Main admin layout with navigation
│   ├── AdminDashboard.tsx       # Dashboard with statistics
│   ├── AdminCustomers.tsx       # Customer management
│   ├── AdminProducts.tsx        # Product CRUD operations
│   ├── AdminOrders.tsx          # Order management
│   ├── AdminPayments.tsx        # Payment tracking
│   ├── AdminContent.tsx         # Content management
│   └── AdminAnalytics.tsx       # Analytics dashboard
├── contexts/
│   └── AuthContext.tsx          # Authentication context
├── components/ui/               # shadcn/ui components
└── integrations/supabase/       # Supabase client and types
```

## API Integration

The admin panel is designed to work with a backend API. Currently using mock data for demonstration. To connect to a real backend:

1. Update the API client in `src/integrations/supabase/client.ts`
2. Implement real API calls in each admin component
3. Set up proper error handling and loading states

## Security Features

- **Role-based Access Control**: Admin routes protected by authentication
- **Row Level Security**: Database policies for data access control
- **Input Validation**: Form validation and sanitization
- **Secure Authentication**: Supabase Auth integration

## Development Notes

- All components follow consistent patterns with loading states and error handling
- Responsive design for mobile and desktop
- TypeScript for type safety
- ESLint for code quality
- Mock data used for development and testing

## Future Enhancements

- Real-time notifications with Supabase subscriptions
- Advanced analytics with charts and graphs
- Bulk operations for products and orders
- Export functionality for reports
- Admin user management
- Audit logs and activity tracking

## Testing

Run the test suite:
```bash
npm run test
```

Run tests in watch mode:
```bash
npm run test:watch
```

## Deployment

Build for production:
```bash
npm run build
```

Preview the production build:
```bash
npm run preview
```