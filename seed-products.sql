-- Seed data for Rice Haven - Premium Rice Products
-- Run this after applying all migrations

-- First, create categories
INSERT INTO public.categories (name, slug, description, is_active, sort_order) VALUES
('Basmati Rice', 'basmati-rice', 'Premium long-grain aromatic rice varieties', true, 1),
('Brown Rice', 'brown-rice', 'Nutritious whole grain rice varieties', true, 2),
('White Rice', 'white-rice', 'Classic refined rice varieties', true, 3),
('Parboiled Rice', 'parboiled-rice', 'Pre-cooked rice with enhanced nutrition', true, 4),
('Organic Rice', 'organic-rice', 'Certified organic rice varieties', true, 5),
('Specialty Rice', 'specialty-rice', 'Unique and exotic rice varieties', true, 6);

-- Insert rice products
INSERT INTO public.products (category_id, name, slug, description, short_description, price, compare_at_price, weight_kg, is_active, is_featured, stock_quantity, sort_order) VALUES
-- Basmati Rice
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'Premium Basmati Rice 1121', 'premium-basmati-1121', 'Extra long grain basmati rice with superior aroma and taste. Perfect for biryani and pulao.', 'Extra long grain basmati rice', 45.99, 52.99, 5, true, true, 100, 1),
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'Golden Sella Basmati Rice', 'golden-sella-basmati', 'Parboiled basmati rice with golden color and enhanced nutrition. Stays separate when cooked.', 'Parboiled golden basmati rice', 38.99, 45.99, 5, true, true, 150, 2),
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'White Sella Basmati Rice', 'white-sella-basmati', 'Premium white sella basmati rice, aged for perfect texture and aroma.', 'Aged white sella basmati rice', 42.99, 48.99, 5, true, false, 120, 3),
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'Traditional Basmati Rice', 'traditional-basmati', 'Authentic traditional basmati rice from the foothills of Himalayas.', 'Traditional Himalayan basmati', 35.99, 42.99, 5, true, false, 80, 4),

-- Brown Rice
((SELECT id FROM categories WHERE slug = 'brown-rice'), 'Organic Brown Rice', 'organic-brown-rice', 'Nutrient-rich organic brown rice, high in fiber and essential minerals.', 'Organic whole grain brown rice', 28.99, 35.99, 5, true, true, 90, 1),
((SELECT id FROM categories WHERE slug = 'brown-rice'), 'Premium Brown Basmati', 'premium-brown-basmati', 'Long grain brown basmati rice with nutty flavor and chewy texture.', 'Long grain brown basmati', 39.99, 45.99, 5, true, false, 70, 2),
((SELECT id FROM categories WHERE slug = 'brown-rice'), 'Short Grain Brown Rice', 'short-grain-brown', 'Short grain brown rice, perfect for sushi and sticky rice dishes.', 'Short grain brown rice', 25.99, 32.99, 5, true, false, 60, 3),

-- White Rice
((SELECT id FROM categories WHERE slug = 'white-rice'), 'Premium Ponni Rice', 'premium-ponni-rice', 'South Indian premium ponni rice, known for its aroma and taste.', 'Authentic South Indian ponni rice', 32.99, 38.99, 5, true, true, 110, 1),
((SELECT id FROM categories WHERE slug = 'white-rice'), 'Sona Masoori Rice', 'sona-masoori-rice', 'Popular South Indian rice variety, perfect for everyday cooking.', 'Everyday South Indian rice', 24.99, 29.99, 5, true, false, 140, 2),
((SELECT id FROM categories WHERE slug = 'white-rice'), 'IR-64 Rice', 'ir64-rice', 'High-yielding rice variety, great for daily consumption.', 'High-yielding everyday rice', 22.99, 27.99, 5, true, false, 160, 3),

-- Parboiled Rice
((SELECT id FROM categories WHERE slug = 'parboiled-rice'), 'Premium Parboiled Rice', 'premium-parboiled-rice', 'Nutrient-enriched parboiled rice with golden color and enhanced nutrition.', 'Nutrient-enriched parboiled rice', 26.99, 32.99, 5, true, false, 100, 1),
((SELECT id FROM categories WHERE slug = 'parboiled-rice'), 'Parboiled Basmati', 'parboiled-basmati', 'Parboiled basmati rice that retains nutrients while being easy to cook.', 'Nutritious parboiled basmati', 36.99, 42.99, 5, true, false, 85, 2),

-- Organic Rice
((SELECT id FROM categories WHERE slug = 'organic-rice'), 'Certified Organic Basmati', 'certified-organic-basmati', '100% certified organic basmati rice, grown without pesticides or chemicals.', 'Certified organic basmati rice', 52.99, 62.99, 5, true, true, 50, 1),
((SELECT id FROM categories WHERE slug = 'organic-rice'), 'Organic Brown Rice', 'organic-brown-rice-certified', 'Certified organic brown rice, rich in nutrients and fiber.', 'Certified organic brown rice', 35.99, 42.99, 5, true, false, 45, 2),

-- Specialty Rice
((SELECT id FROM categories WHERE slug = 'specialty-rice'), 'Red Rice', 'red-rice', 'Nutrient-dense red rice with antioxidant properties and nutty flavor.', 'Antioxidant-rich red rice', 29.99, 36.99, 5, true, false, 40, 1),
((SELECT id FROM categories WHERE slug = 'specialty-rice'), 'Black Rice', 'black-rice', 'Rare black rice, also known as forbidden rice, high in antioxidants.', 'Forbidden black rice', 49.99, 59.99, 5, true, true, 30, 2),
((SELECT id FROM categories WHERE slug = 'specialty-rice'), 'Wild Rice Blend', 'wild-rice-blend', 'Premium blend of wild rice varieties with unique texture and flavor.', 'Exotic wild rice blend', 39.99, 47.99, 5, true, false, 35, 3);

-- Add some sample images (placeholder URLs - replace with actual images)
UPDATE public.products SET
images = ARRAY[
  'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400',
  'https://images.unsplash.com/photo-1536304993881-ff6e9aefacd9?w=400'
]
WHERE slug IN ('premium-basmati-1121', 'golden-sella-basmati', 'organic-brown-rice', 'certified-organic-basmati', 'black-rice');

-- Add product variations (different weights)
INSERT INTO public.products (category_id, name, slug, description, short_description, price, compare_at_price, weight_kg, is_active, is_featured, stock_quantity, sort_order) VALUES
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'Premium Basmati Rice 1121 - 1kg', 'premium-basmati-1121-1kg', 'Extra long grain basmati rice - 1kg pack', '1kg pack of premium basmati', 12.99, 15.99, 1, true, false, 200, 5),
((SELECT id FROM categories WHERE slug = 'basmati-rice'), 'Premium Basmati Rice 1121 - 10kg', 'premium-basmati-1121-10kg', 'Extra long grain basmati rice - 10kg bulk pack', '10kg bulk pack of premium basmati', 399.99, 449.99, 10, true, false, 25, 6);