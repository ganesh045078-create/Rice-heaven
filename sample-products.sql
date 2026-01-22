-- Sample Products for Rice Haven
-- Run this in Supabase SQL Editor to add sample products

-- First, ensure we have categories
INSERT INTO public.categories (name, slug, description, is_active, sort_order) VALUES
('Basmati Rice', 'basmati-rice', 'Premium long-grain aromatic rice varieties', true, 1),
('Sona Masoori', 'sona-masoori', 'Lightweight everyday rice', true, 2),
('Brown Rice', 'brown-rice', 'Nutritious whole grain rice', true, 3),
('Organic Rice', 'organic-rice', 'Pesticide-free natural rice', true, 4)
ON CONFLICT (slug) DO NOTHING;

-- Add sample products
INSERT INTO public.products (
  name, slug, description, short_description, price, compare_at_price,
  weight_kg, stock_quantity, category_id, image_url, images,
  is_active, is_featured, brand, origin, grain_type
) VALUES
(
  'Premium Basmati Rice 5kg',
  'premium-basmati-rice-5kg',
  'Experience the finest quality Basmati rice, known for its exceptional aroma, long grains, and fluffy texture. Perfect for biryani, pulao, and everyday cooking.',
  'Long-grain aromatic rice with superior quality',
  450.00, 500.00, 5.0, 100,
  (SELECT id FROM categories WHERE slug = 'basmati-rice'),
  'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400',
  ARRAY['https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400'],
  true, true, 'Rice Haven', 'Punjab, India', 'Long Grain'
),
(
  'Sona Masoori Rice 10kg',
  'sona-masoori-rice-10kg',
  'Traditional Sona Masoori rice known for its light texture and versatility. Ideal for idli, dosa, and everyday meals.',
  'Lightweight rice perfect for South Indian cuisine',
  320.00, null, 10.0, 150,
  (SELECT id FROM categories WHERE slug = 'sona-masoori'),
  'https://images.unsplash.com/photo-1594756202469-9ff9799b2e4e?w=400',
  ARRAY['https://images.unsplash.com/photo-1594756202469-9ff9799b2e4e?w=400'],
  true, true, 'Rice Haven', 'Andhra Pradesh, India', 'Medium Grain'
),
(
  'Organic Brown Rice 2kg',
  'organic-brown-rice-2kg',
  'Nutrient-rich organic brown rice packed with fiber, vitamins, and minerals. Retains the bran layer for maximum health benefits.',
  'Healthy whole grain rice with bran intact',
  180.00, 200.00, 2.0, 75,
  (SELECT id FROM categories WHERE slug = 'brown-rice'),
  'https://images.unsplash.com/photo-1551462147-ff29053bfc14?w=400',
  ARRAY['https://images.unsplash.com/photo-1551462147-ff29053bfc14?w=400'],
  true, true, 'Rice Haven Organic', 'Karnataka, India', 'Brown Rice'
),
(
  'Premium Organic Basmati 1kg',
  'premium-organic-basmati-1kg',
  'Certified organic Basmati rice grown without pesticides or chemicals. Superior aroma and taste for the health-conscious consumer.',
  'Organic certified aromatic rice',
  120.00, null, 1.0, 200,
  (SELECT id FROM categories WHERE slug = 'organic-rice'),
  'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=400',
  ARRAY['https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=400'],
  true, false, 'Rice Haven Organic', 'Punjab, India', 'Long Grain'
),
(
  'Traditional Sona Masoori 5kg',
  'traditional-sona-masoori-5kg',
  'Authentic Sona Masoori rice with traditional farming methods. Known for its light texture and excellent cooking properties.',
  'Traditional variety with authentic taste',
  280.00, 300.00, 5.0, 120,
  (SELECT id FROM categories WHERE slug = 'sona-masoori'),
  'https://images.unsplash.com/photo-1536304993881-ff6e9eefa2a6?w=400',
  ARRAY['https://images.unsplash.com/photo-1536304993881-ff6e9eefa2a6?w=400'],
  true, false, 'Rice Haven', 'Tamil Nadu, India', 'Medium Grain'
),
(
  'Brown Rice Premium 5kg',
  'brown-rice-premium-5kg',
  'High-quality brown rice with excellent nutritional profile. Rich in fiber and essential nutrients.',
  'Nutrient-dense brown rice variety',
  350.00, null, 5.0, 80,
  (SELECT id FROM categories WHERE slug = 'brown-rice'),
  'https://images.unsplash.com/photo-1586375300773-8384e3e4916f?w=400',
  ARRAY['https://images.unsplash.com/photo-1586375300773-8384e3e4916f?w=400'],
  true, false, 'Rice Haven', 'West Bengal, India', 'Brown Rice'
);