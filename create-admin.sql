-- Create permanent admin user for Rice Haven
-- This creates a dedicated admin account separate from regular users

-- Admin Credentials:
-- Email: admin@ricehaven.com
-- Password: admin123 (CHANGE THIS IN PRODUCTION)

-- Step 1: Create the admin user account manually in Supabase Auth
-- Go to Supabase Dashboard > Authentication > Users > Add User
-- Email: admin@ricehaven.com
-- Password: admin123
-- Auto-confirm: true

-- Step 2: After creating the user, run this SQL to set up admin role:

DO $$
DECLARE
    admin_user_id UUID;
BEGIN
    -- Get the admin user ID
    SELECT id INTO admin_user_id
    FROM auth.users
    WHERE email = 'admin@ricehaven.com';

    -- If admin user exists, set up admin access
    IF admin_user_id IS NOT NULL THEN
        -- Insert admin role
        INSERT INTO public.user_roles (user_id, role)
        VALUES (admin_user_id, 'admin')
        ON CONFLICT (user_id, role) DO NOTHING;

        -- Insert/update profile
        INSERT INTO public.profiles (user_id, full_name, phone)
        VALUES (admin_user_id, 'Rice Haven Administrator', '+1-555-ADMIN')
        ON CONFLICT (user_id) DO UPDATE SET
            full_name = EXCLUDED.full_name,
            phone = EXCLUDED.phone;

        RAISE NOTICE 'Permanent admin account set up for admin@ricehaven.com';
    ELSE
        RAISE NOTICE 'Admin user admin@ricehaven.com not found. Please create the user account first in Supabase Auth.';
    END IF;
END $$;