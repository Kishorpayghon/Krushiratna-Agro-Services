<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product Information</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f0f8ff;
        color: #333;
    }

    /* Header and Navigation */
    header {
        background-color: #2e8b57;
        color: white;
        padding: 15px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    header h1 {
        margin: 0;
        font-size: 24px;
    }
    nav a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
    }
    nav a:hover {
        text-decoration: underline;
    }

    /* Container */
    .container {
        max-width: 1200px;
        margin: 20px auto;
        padding: 0 20px;
    }

    /* Product Card */
    .product {
        background-color: white;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        margin-bottom: 20px;
        padding: 20px;
        transition: transform 0.3s ease;
    }
    .product:hover {
        transform: translateY(-5px);
    }
    .product h2 {
        color: #2e8b57;
    }
    .product p {
        line-height: 1.6;
        text-align: justify;
    }

    /* Footer */
    footer {
        text-align: center;
        padding: 20px;
        background-color: #2e8b57;
        color: white;
        margin-top: 40px;
        border-top-left-radius: 15px;
        border-top-right-radius: 15px;
    }
    footer button {
        background-color: white;
        color: #2e8b57;
        border: none;
        padding: 10px 20px;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
    }
    footer button:hover {
        background-color: #3cb371;
        color: white;
    }
</style>
</head>
<body>

<header>
    <h1>Krushiratna Agri Products</h1>
    <nav>
        <a href="home.jsp">Home</a>
        <a href="Fungi.jsp">Fungi</a>
        <a href="Seeds.jsp">Seeds</a>
        <a href="Organic.jsp">Organic</a>
        <a href="Tools.jsp">Tools</a>
    </nav>
</header>

<div class="container">

    <div class="product">
        <h2>Fungi</h2>
        <p>
            Fungi are a group of eukaryotic organisms that include microorganisms such as yeasts and molds, as well as the more familiar mushrooms. They play a crucial role in decomposing organic material, recycling nutrients in ecosystems, and forming symbiotic relationships with plants through mycorrhizae. Fungi are used in medicine to produce antibiotics and other drugs, and in the food industry for fermentation of products such as bread, beer, and cheese. Edible mushrooms are cultivated worldwide, offering both nutritional and economic benefits. Some fungi can also act as biocontrol agents to protect crops from pests and diseases. They require specific environmental conditions such as moisture, temperature, and substrate to thrive.
        </p>
    </div>

    <div class="product">
        <h2>Seeds</h2>
        <p>
            Seeds are the reproductive units of flowering plants, containing the embryo that develops into a new plant. They store essential nutrients in the form of endosperm or cotyledons, which support germination and early growth. Seed quality is crucial for successful agriculture, influencing crop yield, disease resistance, and adaptability to climate conditions. Modern agricultural practices often involve hybrid seeds, genetically modified seeds, and certified seeds to ensure high productivity. Seeds are also stored in seed banks to preserve biodiversity and protect endangered plant species. Proper storage conditions, including temperature and humidity, are essential for maintaining seed viability over time.
        </p>
    </div>

    <div class="product">
        <h2>Organic Fertilizers</h2>
        <p>
            Organic fertilizers are derived from natural sources such as plant residues, animal manure, compost, and bio-waste. They improve soil fertility by adding essential nutrients and enhancing soil structure, water retention, and microbial activity. Unlike chemical fertilizers, organic fertilizers release nutrients slowly, reducing the risk of over-fertilization and environmental pollution. Common organic fertilizers include vermicompost, bone meal, and green manure. Their use promotes sustainable agriculture, reduces dependence on synthetic chemicals, and supports long-term soil health. Farmers often combine organic and inorganic fertilizers to balance immediate crop needs with soil conservation.
        </p>
    </div>

    <div class="product">
        <h2>Tools</h2>
        <p>
            Agricultural tools encompass a wide range of equipment used to perform tasks such as planting, irrigation, weeding, harvesting, and soil preparation. Tools can be manual, such as hoes and sickles, or mechanized, like tractors, plows, and harvesters. The right tools increase efficiency, reduce labor, and improve crop quality. Modern agriculture increasingly integrates precision tools and smart farming technologies, including sensors, drones, and automated irrigation systems. Proper maintenance, storage, and usage of agricultural tools are essential to prolong their lifespan and ensure safety. Tools play a significant role in boosting productivity and supporting sustainable farming practices.
        </p>
    </div>

    <div class="product">
        <h2>Herbs</h2>
        <p>
            Herbs are plants valued for their medicinal, culinary, and aromatic properties. They are widely cultivated for health benefits, flavoring foods, and in cosmetic and therapeutic applications. Common herbs include basil, mint, coriander, and rosemary. Herbs can be grown in home gardens or large-scale farms and often require specific sunlight, soil, and watering conditions. They contribute to biodiversity, support pollinators, and can be part of organic farming systems. Many herbs contain bioactive compounds with antioxidant, anti-inflammatory, and antimicrobial properties, making them important in traditional and modern medicine.
        </p>
    </div>

    <div class="product">
        <h2>Vegetables</h2>
        <p>
            Vegetables are edible plant parts consumed for their nutritional value, providing vitamins, minerals, fiber, and antioxidants. Cultivation practices vary according to climate, soil, and crop type. Organic and sustainable vegetable farming reduces chemical inputs and promotes soil health. Vegetables can be grown in fields, greenhouses, or hydroponic systems. Crop rotation and pest management are important to maintain yield and prevent disease outbreaks. Regular consumption of vegetables is associated with a reduced risk of chronic diseases. Popular vegetables include tomatoes, carrots, spinach, and beans, each offering unique health benefits.
        </p>
    </div>

    <div class="product">
        <h2>Fruits</h2>
        <p>
            Fruits are the mature ovary of flowering plants, often containing seeds, and serve as a vital source of nutrition for humans and animals. They provide essential vitamins, minerals, fiber, and natural sugars. Fruit cultivation involves selecting the right varieties, ensuring proper pollination, irrigation, and pest control. Organic fruit farming avoids synthetic chemicals, promoting environmental sustainability. Fruits like apples, bananas, oranges, and berries are cultivated worldwide and have economic significance in trade. They also play a key role in cultural, culinary, and medicinal traditions across the globe.
        </p>
    </div>

    <div class="product">
        <h2>Grains</h2>
        <p>
            Grains are small, hard seeds harvested from cereal crops such as rice, wheat, maize, barley, and oats. They serve as staple foods worldwide and are essential for human and animal nutrition. Grains are rich in carbohydrates, proteins, fiber, and micronutrients. Cultivation requires careful soil preparation, irrigation, and pest management. Modern farming uses hybrid and high-yield varieties to maximize production. Grains can be processed into flour, feed, and other products, forming the backbone of the agricultural economy. Proper storage is crucial to prevent spoilage and maintain quality.
        </p>
    </div>

</div>

<footer>
    <button onclick="window.location.href='home.jsp'">Go Back to Home</button>
</footer>

</body>
</html>
