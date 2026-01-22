import { createClient } from '@supabase/supabase-js';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Supabase configuration
const supabaseUrl = 'https://gpnbvmautwlyxnmbuenr.supabase.co';
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdwbmJ2bWF1dHdseXhubWJ1ZW5yIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg1NzIyOTQsImV4cCI6MjA4NDE0ODI5NH0.he-oa7eIF8AQ0jN07LyqlZSMGbE3GHeN1Zg55WiePtc';

const supabase = createClient(supabaseUrl, supabaseKey);

async function seedBlogPosts() {
  try {
    console.log('Reading sample blog posts SQL file...');
    const sqlFile = path.join(__dirname, 'sample-blog-posts.sql');
    const sqlContent = fs.readFileSync(sqlFile, 'utf8');

    console.log('Executing SQL to insert sample blog posts...');

    // Since we can't execute raw SQL with the Supabase client directly,
    // we'll insert the posts one by one using the API
    const blogPosts = [
      {
        title: 'The Art of Cooking Perfect Rice: Traditional Methods vs Modern Techniques',
        slug: 'art-of-cooking-perfect-rice',
        excerpt: 'Discover the secrets of cooking flawless rice using both traditional and contemporary methods. From soaking techniques to the perfect water-to-rice ratio.',
        content: `<h2>Introduction</h2>
<p>Rice has been a staple food for thousands of years, and the art of cooking it perfectly has evolved significantly. Whether you prefer the traditional absorption method or modern appliances, understanding the fundamentals can make all the difference.</p>

<h2>Traditional Cooking Methods</h2>
<p>The traditional method involves rinsing the rice thoroughly, then cooking it in a pot with the right amount of water. The key is to bring it to a boil, then reduce heat and let it simmer until all water is absorbed.</p>

<h3>Key Steps:</h3>
<ul>
<li>Rinse rice until water runs clear</li>
<li>Use 1:2 rice to water ratio for white rice</li>
<li>Bring to boil, then simmer covered for 18-20 minutes</li>
<li>Let stand for 5 minutes before fluffing</li>
</ul>

<h2>Modern Techniques</h2>
<p>Today, rice cookers and pressure cookers have revolutionized rice cooking. These appliances take the guesswork out of the process and consistently produce perfect results.</p>

<h3>Benefits of Modern Methods:</h3>
<ul>
<li>Consistent results every time</li>
<li>Set-it-and-forget-it convenience</li>
<li>Multiple cooking functions</li>
<li>Keep warm feature</li>
</ul>

<h2>Pro Tips for Perfect Rice</h2>
<p>Regardless of your method, these tips will help you achieve restaurant-quality rice:</p>
<ol>
<li>Always rinse your rice to remove excess starch</li>
<li>Use the correct water-to-rice ratio</li>
<li>Don't stir the rice while cooking</li>
<li>Let it rest after cooking</li>
<li>Fluff with a fork, not a spoon</li>
</ol>`,
        featured_image: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?auto=format&fit=crop&w=800&q=80',
        is_published: true,
        published_at: new Date().toISOString()
      },
      {
        title: 'Health Benefits of Rice: Nutrition Facts and Dietary Considerations',
        slug: 'health-benefits-of-rice',
        excerpt: 'Explore the nutritional profile of rice and how it contributes to a healthy diet. Learn about different rice varieties and their unique health benefits.',
        content: `<h2>Nutritional Profile of Rice</h2>
<p>Rice is not just a carbohydrate source—it's a complex grain that provides essential nutrients for overall health. Different varieties offer unique nutritional benefits.</p>

<h2>White Rice vs Brown Rice</h2>
<p>While white rice is refined and brown rice retains its bran layer, both have their place in a healthy diet.</p>

<h3>White Rice:</h3>
<ul>
<li>Easily digestible</li>
<li>Lower in fiber but higher in calories per volume</li>
<li>Good source of quick energy</li>
<li>Fortified varieties provide B vitamins</li>
</ul>

<h3>Brown Rice:</h3>
<ul>
<li>Higher in fiber and nutrients</li>
<li>Contains bran and germ layers</li>
<li>Rich in manganese, selenium, and B vitamins</li>
<li>May help with weight management</li>
</ul>

<h2>Other Rice Varieties</h2>
<p>Beyond white and brown, there are many rice varieties with unique nutritional profiles:</p>

<h3>Black Rice (Forbidden Rice):</h3>
<p>High in antioxidants, particularly anthocyanins. Contains more protein than other rice varieties.</p>

<h3>Red Rice:</h3>
<p>Unpolished rice with bran layer intact. Good source of iron and fiber.</p>

<h3>Wild Rice:</h3>
<p>Actually a grass seed, not true rice. High in protein and minerals.</p>

<h2>Dietary Considerations</h2>
<p>Rice can fit into various dietary patterns:</p>
<ul>
<li><strong>Gluten-Free:</strong> Naturally gluten-free</li>
<li><strong>Vegan/Vegetarian:</strong> Plant-based protein source</li>
<li><strong>Low-Fat:</strong> Naturally low in fat</li>
<li><strong>Diabetic-Friendly:</strong> Low glycemic index varieties available</li>
</ul>

<h2>Portion Control and Balance</h2>
<p>Like any carbohydrate, rice should be enjoyed in moderation as part of a balanced diet. Pair it with vegetables, lean proteins, and healthy fats for optimal nutrition.</p>`,
        featured_image: 'https://images.unsplash.com/photo-1536304993881-ff6e9aefacd8?auto=format&fit=crop&w=800&q=80',
        is_published: true,
        published_at: new Date().toISOString()
      },
      {
        title: 'Sustainable Rice Farming: Environmental Impact and Future Practices',
        slug: 'sustainable-rice-farming',
        excerpt: 'Learn about sustainable rice farming practices and their importance for environmental conservation and food security.',
        content: `<h2>The Environmental Impact of Rice Farming</h2>
<p>Rice farming, while essential for global food security, has significant environmental implications. Understanding these impacts is crucial for developing sustainable practices.</p>

<h2>Methane Emissions</h2>
<p>Rice paddies are one of the largest sources of methane emissions from agriculture. When rice fields are flooded, anaerobic conditions promote methane production by microorganisms.</p>

<h3>Current Challenges:</h3>
<ul>
<li>Methane contributes to climate change</li>
<li>Flooded fields create anaerobic environments</li>
<li>Traditional farming methods exacerbate emissions</li>
</ul>

<h2>Water Usage</h2>
<p>Rice requires significant amounts of water—approximately 2,000-3,000 liters per kilogram of rice produced.</p>

<h3>Water-Related Issues:</h3>
<ul>
<li>Competition with other crops</li>
<li>Groundwater depletion</li>
<li>Impact on local ecosystems</li>
</ul>

<h2>Sustainable Solutions</h2>
<p>Innovative farming techniques are helping reduce the environmental impact of rice production.</p>

<h3>Alternate Wetting and Drying (AWD):</h3>
<p>This method involves periodically draining fields to reduce methane emissions while maintaining yield.</p>

<h3>System of Rice Intensification (SRI):</h3>
<ul>
<li>Reduces water usage by 25-50%</li>
<li>Uses younger seedlings</li>
<li>Requires less fertilizer</li>
<li>Can increase yields</li>
</ul>

<h3>Organic Rice Farming:</h3>
<ul>
<li>Eliminates chemical pesticides and fertilizers</li>
<li>Promotes biodiversity</li>
<li>Builds soil health</li>
<li>May command premium prices</li>
</ul>

<h2>Future Innovations</h2>
<p>Technology and research are driving new sustainable rice farming approaches.</p>

<h3>Climate-Resilient Varieties:</h3>
<p>Developing rice varieties that can withstand drought, flooding, and temperature extremes.</p>

<h3>Precision Agriculture:</h3>
<p>Using sensors, drones, and AI to optimize resource usage and reduce environmental impact.</p>

<h3>Integrated Farming Systems:</h3>
<p>Combining rice with aquaculture, livestock, or other crops to create more sustainable and profitable systems.</p>

<h2>Consumer Role</h2>
<p>Consumers can support sustainable rice farming by:</p>
<ul>
<li>Choosing certified sustainable rice</li>
<li>Supporting local farmers</li>
<li>Reducing food waste</li>
<li>Being mindful of water usage</li>
</ul>

<h2>Conclusion</h2>
<p>Sustainable rice farming is essential for feeding a growing population while protecting our planet. By adopting innovative practices and supporting sustainable initiatives, we can ensure rice remains a staple food for future generations.</p>`,
        featured_image: 'https://images.unsplash.com/photo-1500651230702-0e2d8a49d4ad?auto=format&fit=crop&w=800&q=80',
        is_published: true,
        published_at: new Date().toISOString()
      }
    ];

    for (const post of blogPosts) {
      const { data, error } = await supabase
        .from('blog_posts')
        .insert([post]);

      if (error) {
        console.error('Error inserting blog post:', error);
      } else {
        console.log(`Successfully inserted blog post: ${post.title}`);
      }
    }

    console.log('Sample blog posts seeding completed!');
  } catch (error) {
    console.error('Error seeding blog posts:', error);
  }
}

seedBlogPosts();