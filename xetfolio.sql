-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 08, 2025 at 04:03 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u975049586_portfolio`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `pic` varchar(100) NOT NULL,
  `type` enum('Admin','Author','Editor','Guest') NOT NULL DEFAULT 'Guest'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `email`, `pass`, `status`, `created_at`, `pic`, `type`) VALUES
(5, 'xetfolio', 'eshasan1287005@gmail.com', '$2y$10$w87LXUskER4Q2CV433J4QuMCIdTqssxZ.k1Vr1gPdRcG3z2CRok6y', 'active', '2025-07-19 12:00:01', '', 'Admin');

-- --------------------------------------------------------

--
-- Table structure for table `blog`
--

CREATE TABLE `blog` (
  `id` int(11) NOT NULL,
  `blog_title` varchar(255) NOT NULL,
  `blog_cat_id` int(11) NOT NULL,
  `created_date` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by_admin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog`
--

INSERT INTO `blog` (`id`, `blog_title`, `blog_cat_id`, `created_date`, `created_by_admin`) VALUES
(34, 'Childrens are playing football on a sunny beach', 3, '2025-06-30 13:25:24', 1),
(35, 'Xetlab – Building Digital Futures with Passion', 5, '2025-07-20 20:13:34', 5),
(36, 'The Future of Cybersecurity for Businesses & Learners', 5, '2025-07-22 18:22:56', 5),
(37, 'If your achievements are history, let your struggles be the guidebook for the future', 6, '2025-07-31 19:55:25', 5);

-- --------------------------------------------------------

--
-- Table structure for table `blog_comments`
--

CREATE TABLE `blog_comments` (
  `id` int(11) NOT NULL,
  `blog_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_approved` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blog_comments`
--

INSERT INTO `blog_comments` (`id`, `blog_id`, `name`, `email`, `comment`, `created_at`, `is_approved`) VALUES
(1, 36, 'Spider', 'spider@mail.com', 'This is testing comment', '2025-07-23 15:14:45', 0),
(2, 36, 'Spider', 'spider@mail.com', 'This is testing comment', '2025-07-23 15:14:52', 0);

-- --------------------------------------------------------

--
-- Table structure for table `blog_description`
--

CREATE TABLE `blog_description` (
  `id` int(11) NOT NULL,
  `blog_id` int(11) NOT NULL,
  `short_description` mediumtext DEFAULT NULL,
  `full_description` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_description`
--

INSERT INTO `blog_description` (`id`, `blog_id`, `short_description`, `full_description`) VALUES
(29, 34, 'Two children play football on a sandy beach, laughing as they chase the ball barefoot under the warm sun. Waves crash nearby, and their footprints scatter behind them as they run with joy and energy, enjoying the carefree fun of a perfect seaside day.', '<p>Two children are playing football on a sunny beach, enjoying the fresh sea breeze and the soft, warm sand beneath their feet. They take turns kicking a lightweight ball, running and laughing as waves gently roll onto the shore nearby. The open space allows them to move freely, improving their coordination, balance, and teamwork in a natural and playful environment. Surrounded by the sound of seagulls and the rhythm of the ocean, their game becomes a blend of physical activity and pure joy, making the beach a perfect setting for outdoor fun and healthy development.</p><p><img src=\"https://xetroot.com//images/uploads/blog_img_6865ff8fd697e.webp\" width=\"600\" height=\"399\"></p>'),
(30, 35, 'Xetlab is a modern IT firm dedicated to providing creative and customized technology solutions including web development, mobile apps, e-commerce, and digital marketing. Founded with a passion for innovation, Xetlab helps businesses and individuals build their digital future with trust, performance, and excellence.', '<h2>Xetlab – Building Digital Futures with Passion</h2><p>In a world driven by technology, having a strong digital presence is no longer optional — it’s essential. That’s why I founded <strong>Xetlab</strong>, a next-generation IT firm focused on delivering innovative, reliable, and scalable solutions to help businesses and individuals thrive in the digital age.</p><h3>🚀 The Beginning of a Journey</h3><p>Despite coming from a general education background, my passion for technology kept pushing me beyond traditional paths. I learned, experimented, and evolved — from coding websites late at night to managing full-fledged client projects.</p><p>That learning curve, fueled by curiosity and ambition, led to the creation of <strong>Xetlab</strong> — not just an IT service provider, but a creative space for innovation, impact, and transformation.</p><h3>🎯 Our Vision</h3><p>To become a trusted name in the IT sector by providing creative, intelligent, and tailor-made solutions that empower clients to reach their digital goals — regardless of their size, industry, or location.</p><h3>🛠️ Our Services</h3><p>At Xetlab, we don’t believe in one-size-fits-all. Our services are designed to meet diverse digital needs:</p><h4>1. <strong>Website Design &amp; Development</strong></h4><p>We build responsive, fast, and visually stunning websites — from landing pages to enterprise portals. Whether you\'re a startup, agency, or business owner, we craft the digital identity you deserve.</p><h4>2. <strong>E-Commerce Development</strong></h4><p>Want to sell online? We create high-converting e-commerce stores on platforms like Shopify, WooCommerce, and custom stacks. Secure, optimized, and user-friendly.</p><h4>3. <strong>Mobile App Development</strong></h4><p>Our team develops scalable, cross-platform mobile apps for Android and iOS, blending performance with great UI/UX.</p><h4>4. <strong>Custom Software Solutions</strong></h4><p>We help businesses solve unique challenges with tailored software — be it inventory management, customer tracking, booking systems, or automation tools.</p><h4>5. <strong>Digital Marketing &amp; SEO</strong></h4><p>From branding to traffic generation, we help you grow online. Our SEO, content strategy, and marketing campaigns are result-driven and customized.</p><h4>6. <strong>Tech Consulting &amp; Support</strong></h4><p>Need help with your digital transformation strategy? Our experts guide you with market insights, infrastructure planning, and tech support.</p><h3>👨‍💻 Our Team</h3><p>Behind Xetlab is a team of passionate developers, designers, marketers, and problem solvers. Each project is a collaborative effort — mixing creativity with functionality. We\'re not just coders or designers — we\'re digital architects.</p><p>We also believe in continuous learning. Our team regularly updates skills to stay aligned with the latest tech trends and frameworks (React, Node.js, Laravel, AI tools, and more).</p><h3>💼 Our Clients</h3><p>We’ve worked with:</p><ul><li>Local businesses</li><li>Entrepreneurs</li><li>Nonprofits</li><li>E-learning platforms</li><li>Overseas clients looking to outsource quality development</li></ul><p>Client satisfaction is our top priority, and we aim for long-term partnerships, not one-time transactions.</p><h3>💡 What Makes Xetlab Different?</h3><ul><li>✔️ Custom Solutions, Not Templates</li><li>✔️ Affordable Yet Professional</li><li>✔️ Transparent Communication</li><li>✔️ Fast Turnaround</li><li>✔️ After-Service Support</li><li>✔️ Scalable Technologies</li></ul><h3>🌍 Our Future Goals</h3><ul><li>Expand our global footprint in the freelance and B2B sectors</li><li>Launch our own SaaS products</li><li>Collaborate with educational institutions to build skill-based learning platforms</li><li>Empower youth through internships and workshops in tech</li></ul><h2>✨ Final Words</h2><p><strong>Xetlab</strong> is not just a company — it\'s my story, my mission, and my commitment to quality tech solutions. We’re here to empower ideas, build dreams, and leave a mark in the digital world.</p><p>If you’re looking for a tech partner who truly cares about your goals — we’d love to work with you.</p><p>👉 <strong>Visit us at [your website/portfolio] or get in touch today!</strong></p>'),
(31, 36, 'Xetlab is a cutting-edge cybersecurity platform that protects businesses with AI-driven threat detection, compliance solutions, and 24/7 monitoring—while also training the next generation of cyber professionals through hands-on labs, real-world simulations, and industry certifications. Whether you\'re safeguarding your enterprise or building elite cyber skills, Xetlab delivers smart security, real-world experience, and future-ready defense.\r\n\r\n🔗 Explore more: xetroot.com\r\n\r\n#CyberSecurity #ThreatProtection #CyberTraining #Xetlab #SecureTheFuture', '<p>In today’s digital world, cyber threats evolve faster than traditional defenses can keep up. Businesses face relentless attacks—ransomware, data breaches, zero-day exploits—while cybersecurity professionals struggle with skill gaps and outdated training. Xetlab bridges this gap, offering enterprise-grade security solutions and hands-on cyber training—all designed to outpace threats.</p><p>&nbsp;</p><h2>Why Cybersecurity Can’t Wait</h2><ul><li><strong>-For Businesses</strong>: A single breach can cost millions in fines, downtime, and lost trust.</li><li><strong>-For Professionals</strong>: Cyber skills must stay ahead of hackers—theory alone isn’t enough.</li></ul><p>Xetlab delivers real-world protection for businesses and real-world training for defenders, ensuring security isn’t just reactive—it’s proactive, intelligent, and battle-tested.</p><p>&nbsp;</p><h2>How Xetlab Secures Businesses</h2><h4>1 AI-Powered Threat Detection &amp; Response</h4><ul><li>-Real-time monitoring with machine learning to spot anomalies before they escalate.</li><li>-Automated incident response to neutralize threats instantly.</li></ul><h4>2 Military-Grade Data Protection</h4><ul><li>-End-to-end encryption (GDPR, HIPAA, CCPA compliant).</li><li>-Zero Trust Architecture—verify every access request, every time.</li></ul><h4>3 Secure Cloud &amp; Hybrid Networks</h4><ul><li>-DDoS mitigation, secure API gateways, and cloud-native defenses.</li><li>-24/7 SOC (Security Operations Center) support.</li></ul><h4>4 Employee Cyber Awareness Training</h4><ul><li>-Phishing simulations, secure password practices, and compliance training.</li><li>-Reduce human error—the #1 cause of breaches.</li></ul><p>&nbsp;</p><h2>How Xetlab Trains the Next Cyber Defenders</h2><h4>1 Real-World Cyber Labs (No Setup Needed) 🌐</h4><ul><li>-Access virtual SOCs, penetration testing labs, and forensic environments instantly.</li><li>-Practice on real malware, ransomware, and attack simulations—no local setup required.</li></ul><h4>2 Industry-Aligned Certification Tracks</h4><ul><li>-Ethical Hacking (CEH, OSCP)</li><li>-Security+ &amp; CySA+ Prep</li><li>-Threat Hunting &amp; Digital Forensics</li></ul><h4>3 Gamified Cyber Ranges</h4><ul><li>-Compete in CTF (Capture the Flag) challenges.</li><li>-Train in red team vs. blue team scenarios.</li></ul><h4>4 Build Custom Cyber Labs</h4><ul><li>-Spin up custom networks—firewalls, honeypots, malware analysis sandboxes.</li><li><p>-Perfect for corporate training, universities, or self-paced learning.</p><p>&nbsp;</p></li></ul><h2>Why Xetlab Stands Out</h2><figure class=\"table\"><table><tbody><tr><td>For Businesses</td><td>For Cyber Learners</td></tr><tr><td>✔ AI-driven threat hunting</td><td>✔ Learn by doing—no dry lectures</td></tr><tr><td>✔ 24/7 security monitoring</td><td>✔ Hands-on labs, anytime, anywhere</td></tr><tr><td>✔ Compliance made easy</td><td>✔ Certifications that employers value</td></tr><tr><td>✔ Scalable for any size</td><td>✔ Compete, collaborate, and skill up fast</td></tr></tbody></table></figure><h2>&nbsp;</h2><h2>Secure Your Future—Today</h2><p>Whether you\'re a business leader needing ironclad security or an aspiring cyber pro looking to train like the experts, Xetlab delivers.</p><p>🔗 Explore Xetlab’s solutions: https://xetroot.com</p><p>#CyberSecurity #ThreatDetection #CyberTraining #Xetlab #SecureTheFuture</p><h2>&nbsp;</h2><h2>Why This Works</h2><ul><li>-Professional yet engaging – Balances corporate security needs with dynamic cyber training.</li><li>-Clear value for both businesses &amp; learners – Shows Xetlab’s dual expertise.</li><li>-Structured for readability – Uses tables, bullet points, and bold highlights.</li><li>-Strong CTA – Directs readers to learn more.</li></ul><p>&nbsp;</p><p><strong>__Editor</strong><br><i>Rubaiyat Afreen</i></p>'),
(32, 37, 'A thoughtful reflection urging professionals to share their struggles along with successes, so that future generations grow up valuing resilience over perfection.', '<p><strong>“If your achievements are history, let your struggles be the guidebook for the future…”</strong></p><p>You are a proud government official. With your crisp uniform, organized desk, and punctual routine, you seem like the very embodiment of discipline and professionalism. Every notice, event, and official moment is shared proudly on social media — and it truly does reflect a sense of transparency and dedication. Since you\'re working with public funds in a public institution, keeping people informed is indeed admirable.</p><p>But behind every polished post is a story not always told. A young boy or girl — maybe your own child, maybe someone else\'s — is watching these updates and forming ideas about life. To them, it looks like life is always neat, perfect, and beautifully framed. What they don’t see is your past: skipping school to play in the fields, walking through muddy roads to attend classes in the rain, feeling anxious at your first job interview, making decisions that didn’t always work out, crying silently in frustration — and yet, never giving up.</p><p>Have you ever tried sharing those moments with them? That the person you are today was shaped by a hundred rejections, a thousand mistakes, and countless sleepless nights? Because what they are seeing is only the result, not the resilience. They’re exposed to a filtered world where flaws are hidden, and perfection seems normal. That illusion can crush confidence. They might start believing: “If I make mistakes, I’m a failure,” or “Why can’t I be as perfect?”</p><p>If only they knew the truth — that at their age, you walked to school with secondhand books, roamed the streets in pajamas during festivals, and often lost your way before you found it again. Then maybe they wouldn’t fear failure. Maybe they’d take mistakes as part of growth and give themselves the patience they deserve.</p><p>So yes, your achievements deserve recognition. But your struggles — those raw, unfiltered, human experiences — are no less valuable. They are living lessons, stories that can guide, inspire, and protect future generations from the illusion of perfection.</p><p><strong>Share your story — the full story.</strong> Because your legacy isn’t just in the pride you carry, but in the courage you show. Let your life’s picture be rich not just in the frame, but in the truth it tells.<br><br><strong>__Editor</strong><br><i>Esteham H. Zihad Ansari</i></p>');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `cat_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `cat_name`, `created_at`) VALUES
(1, 'Domain', '2025-05-13 05:11:05'),
(2, 'Test 1 category', '2025-05-13 11:54:55'),
(3, 'News', '2025-05-17 03:17:21'),
(4, 'Hello', '2025-07-20 19:15:18'),
(5, 'Blog', '2025-07-20 20:12:26'),
(6, 'Reflective Discussion', '2025-07-31 19:52:07');

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `id` int(11) NOT NULL,
  `commenter_name` varchar(100) NOT NULL,
  `commenter_email` varchar(150) NOT NULL,
  `comment_text` mediumtext NOT NULL,
  `allowed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `blog_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `message`
--

CREATE TABLE `message` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `message`
--

INSERT INTO `message` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(7, 'test may work', 'muhammadhafizurrahmanSpiDer@gmail.com', 'no way', '1<br />\r\nServices<br />\r\n1<br />\r\nDomains<br />\r\n0<br />\r\nTickets<br />\r\n2<br />\r\nInvoices<br />\r\n  Your Active Products/Services<br />\r\nActive<br />\r\nTarzan nvme Packages yearly - Nvme 2 gb Package finland<br />\r\nEsteham H. Zihad Ansari.xyz<br />\r\n <br />\r\nView More...<br />\r\n  Overdue Invoices<br />\r\nYou have 2 overdue invoice(s) with a total balance due of ৳1647.00BDT. Pay them now to avoid any interruptions in service.<br />\r\n<br />\r\n  Register a New Domain<br />\r\n  Recent News<br />\r\n20 জিবি হোস্টিং এবং .COM ডোমেইন 1399 টাকা অফার টি সীমিত সময়ের জন্য।<br />\r\nWednesday, January 1st, 2025<br />\r\n.com ডোমেইন রেজিস্ট্রেশন মাত্র 1049 টাকা।<br />\r\nMonday, December 2nd, 2024', '2025-06-25 13:21:03'),
(8, 'MD. Esteham H. Zihad Ansari আরো', 'eshasan1287005@gmail.com', 'Test subjectএটাও', 'This is a tesr detective এটা একটা টেস্ট ছিল', '2025-06-25 21:56:17'),
(9, 'Search Engine Index', 'submissions@searchindex.site', 'Add Esteham H. Zihad Ansari.xyz to Google Search Index!', 'Hello,<br />\r\n<br />\r\nfor your website do be displayed in searches your domain needs to be indexed in the Google Search Index.<br />\r\n<br />\r\nTo add your domain to Google Search Index now, please visit <br />\r\n<br />\r\nhttps://SearchRegister.info/', '2025-06-25 22:06:23'),
(10, 'Hello', 'eshasan1287005@gmail.com', 'Test subject', '🤢🤮🤢', '2025-06-26 22:38:16'),
(11, 'Mike Vincent Frangois', 'info@speed-seo.net', 'Find Esteham H. Zihad Ansari.xyz SEO Issues totally free', 'Hi, <br />\r\nWorried about hidden SEO issues on your website? Let us help — completely free. <br />\r\nRun a 100% free SEO check and discover the exact problems holding your site back from ranking higher on Google. <br />\r\n <br />\r\nRun Your Free SEO Check Now <br />\r\nhttps://www.speed-seo.net/check-site-seo-score/ <br />\r\n <br />\r\nOr chat with us and our agent will run the report for you: https://www.speed-seo.net/whatsapp-with-us/ <br />\r\n <br />\r\nBest regards, <br />\r\n <br />\r\n <br />\r\nMike Vincent Frangois<br />\r\n <br />\r\nSpeed SEO Digital <br />\r\nEmail: info@speed-seo.net <br />\r\nPhone/WhatsApp: +1 (833) 454-8622', '2025-06-28 20:04:29'),
(12, 'Joanna Riggs', 'joannariggs83@gmail.com', 'Video Promotion for your website', 'Hi,<br />\r\n<br />\r\nI just visited Esteham H. Zihad Ansari.xyz and wondered if you&#039;d ever thought about having an engaging video to explain what you do?<br />\r\n<br />\r\nA couple of samples to check out for a Service and a Product:<br />\r\n<br />\r\nhttps://www.youtube.com/watch?v=uMI9l_FHwA8<br />\r\n<br />\r\nhttps://www.youtube.com/watch?v=67neUK1vylc<br />\r\n<br />\r\nOur prices start from just $195 (USD).<br />\r\n<br />\r\nLet me know if you&#039;re interested in seeing more samples of our previous work or have any questions.<br />\r\n<br />\r\nRegards,<br />\r\nJoanna', '2025-06-30 08:52:21'),
(13, 'Mike Christophe Morel', 'info@digital-x-press.com', 'Add AEO to your SEO strategies today !', 'Hi, <br />\r\nI understand that most website owners struggle grasping that organic ranking growth is a long-term game and a well-planned ongoing investment. <br />\r\n <br />\r\nThe reality is, very few businesses have the dedication to wait for the progressive yet significant benefits that can completely boost their online presence. <br />\r\n <br />\r\nWith constant algorithm changes, a consistent, long-term strategy including Answer Engine Optimization (AEO) is essential for getting a positive ROI. <br />\r\n <br />\r\nIf you agree this as the right approach, collaborate with us! <br />\r\n <br />\r\nExplore Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ <br />\r\n <br />\r\nTalk to Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ <br />\r\n <br />\r\nWe offer exceptional performance for your resources, and you will appreciate choosing us as your growth partner. <br />\r\n <br />\r\nWarm regards, <br />\r\nDigital X SEO Experts <br />\r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-07-03 14:12:20'),
(14, 'Manshi Dubey', 'manshidubey028@gmail.com', 'Re: New Message !!', 'Hi,<br />\r\n <br />\r\nI checked your website. You have an impressive site but ranking is not good on Google, Yahoo and Bing.<br />\r\n <br />\r\nWould you like to optimize your site?<br />\r\n <br />\r\nI will be happy to share with you our strategies with packages details.<br />\r\n <br />\r\nCan I send?<br />\r\n<br />\r\nWarm regards,<br />\r\nManshi', '2025-07-11 16:10:24'),
(15, 'Mike Patrick Taylor', 'info@strictlydigital.net', 'Semrush links for xetroot.com', 'Hi there, <br />\r\n <br />\r\nGetting some collection of links linking to xetroot.com could have zero worth or harmful results for your business. <br />\r\n <br />\r\nIt really isn’t important the total external links you have, what is crucial is the amount of keywords those domains appear in search for. <br />\r\n <br />\r\nThat is the most important factor. <br />\r\nNot the overrated Moz DA or ahrefs DR score. <br />\r\nThese can be faked easily. <br />\r\nBUT the number of ranking keywords the sites that link to you rank for. <br />\r\nThat’s what really matters. <br />\r\n <br />\r\nMake sure these backlinks point to your website and you will ROCK! <br />\r\n <br />\r\nWe are providing this powerful service here: <br />\r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ <br />\r\n <br />\r\nIn doubt, or need more information, chat with us here: <br />\r\nhttps://www.strictlydigital.net/whatsapp-us/ <br />\r\n <br />\r\nKind regards, <br />\r\nMike Patrick Taylor<br />\r\n <br />\r\nstrictlydigital.net <br />\r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-07-13 21:41:14'),
(16, 'AhmetAlode', 'morrismi1@outlook.com', 'Choice', 'I&#039;m Ahmet, a bank staff in a Turkish bank. I&#039;ve been looking for someone who has the same nationality as you. A citizen of your country died in the recent earthquake in Turkey, he had in our bank fixed deposit of $11.5 million. <br />\r\n <br />\r\nIf my bank executive finds out about his death ,They would use the funds for themselves, I would like to prevent that from happening only if I get your cooperation, I knew about it because I was his account manager. Last week my bank held a meeting for the purpose of a bank audit to note abandoned deposit accounts. that&#039;s why I&#039;m looking for a solution to deal with this situation because if my bank discovers his death, they will divert the funds to the board of directors.  I don&#039;t want that to happen. <br />\r\n <br />\r\nI request your cooperation to introduce you as the kin/heir of the account as you are of the same nationality as him.  There is no risk;  the transaction is carried out under a legal agreement that protects you from infringement. I suggest we split the funds, 60/40 and 40 for me. I need this fund for my daughter&#039;s surgery so keep this info confidential. email me so i can provide you with more info  ahmetartk67@outlook.com', '2025-07-14 12:23:26'),
(17, 'Jodie Fison', 'hacked@xetroot.com', 'Your WebSite Has Been Hacked', 'We have hacked your website https://xetroot.com and extracted your databases.<br />\r\n<br />\r\nHow did this happen?<br />\r\n<br />\r\nOur team has found a vulnerability within your site that we were able to exploit. After finding the vulnerability we were able to get your database credentials and extract your entire database and move the information to an offshore server.<br />\r\n<br />\r\nWhat does this mean?<br />\r\n<br />\r\nWe will systematically go through a series of steps of totally damaging your reputation. First your database will be leaked or sold to the highest bidder which they will use with whatever their intentions are. Next if there are e-mails found they will be e-mailed that their information has been sold or leaked and your site https://xetroot.com was at fault thusly damaging your reputation and having angry customers/associates with whatever angry customers/associates do. Lastly any links that you have indexed in the search engines will be de-indexed based off of blackhat techniques that we used in the past to de-index Our targets.<br />\r\n<br />\r\nHow do i stop this?<br />\r\n<br />\r\nWe are willing to refrain from destroying your site&#039;s reputation for a small fee. The current fee is $5000 in bitcoins (0.043 BTC).<br />\r\n<br />\r\nSend the bitcoin to the following Bitcoin address (Make sure to copy and paste):<br />\r\n<br />\r\n bc1qaxseax8e4mygshwd96e3s2qwcekvy8ceu7wegq <br />\r\n<br />\r\nOnce you have paid we will automatically get informed that it was your payment. Please note that you have to make payment within 5 days after receiving this e-mail or the database leak, e-mails dispatched, and de-index of your site WiLL start!<br />\r\n<br />\r\nHow do i get Bitcoins?<br />\r\n<br />\r\nYou can easily buy bitcoins via several websites or even offline from a Bitcoin-ATM.<br />\r\n<br />\r\nWhat if i don&#039;t pay?<br />\r\n<br />\r\nWe will start the attack at the indicated date and uphold it until you do, there&#039;s no counter measure to this, you will Only end up wasting more money trying to find a solution. We will completely destroy your reputation amongst google and your customers.<br />\r\n<br />\r\nThis is not a hoax, do not reply to this email, don&#039;t try to reason or negotiate, we will not read any replies. Once you have paid we will stop what we were doing and you will never hear from us again!<br />\r\n<br />\r\nPlease note that Bitcoin is anonymous and no one will find out that you have complied.', '2025-07-19 11:34:01'),
(18, 'Michaelnunty', 'zamocherie5@gmail.com', 'Bitmain Antminer Bitcoin Mining Machines Bitmain Antminer Shop', 'We are specializing in providing Bitmain, Whatsminer, Avalon and other well-known Crypto Mining Machines for global miners. We would like to find a way to help you make more profit. <br />\r\nBitcoin Mining Machine <br />\r\nAntminer Asic, Whatsminer <br />\r\nALL MINER COMES WITH 150 DAYS WARRANTY <br />\r\nPROFITABLE MINERS AVAILABLE IN STOCK <br />\r\nA place to discuss all aspects of Bitcoin Mining from miners, hosting facilities, immersion equipment to wind turbines and hydroelectric plants. If it has a place in Bitcoin Mining Machines, it has a place here. <br />\r\nAll miners are tested before shipment. <br />\r\nVISIT OUR WEBSITE LINK <br />\r\nhttps://bitmainantminershop.com/ <br />\r\nEmail Address... Contact@bitmainantminershop.com <br />\r\nWhatsApp Number.. +49 1521 9458557', '2025-07-21 10:07:12'),
(19, 'Mike Jiirqen Nilsson', 'info@professionalseocleanup.com', 'Urgent: Toxic Links Found on xetroot.com', 'Hi, <br />\r\nWhile reviewing xetroot.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. <br />\r\n <br />\r\nWe can clean up your link profile and protect your rankings — all for just $5. <br />\r\n <br />\r\nFix it now before Google does: <br />\r\nhttps://www.professionalseocleanup.com/ <br />\r\n <br />\r\nNeed help or questions? Chat here: <br />\r\nhttps://www.professionalseocleanup.com/whatsapp/ <br />\r\n <br />\r\nBest, <br />\r\nMike Jiirqen Nilsson<br />\r\n <br />\r\n+1 (855) 221-7591 <br />\r\ninfo@professionalseocleanup.com', '2025-07-25 15:56:53'),
(20, 'Mike Claude Fischer', 'mike@monkeydigital.co', 'Increase Your Website Traffic with Geo-Targeted Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, <br />\r\n <br />\r\nI wanted to check in with something that could seriously improve your website’s traffic. We work with a trusted ad network that allows us to deliver authentic, country-targeted social ads traffic for just $10 per 10,000 visits. <br />\r\n <br />\r\nThis isn&#039;t fake traffic—it’s engaged traffic, tailored to your chosen market and niche. <br />\r\n <br />\r\nWhat you get: <br />\r\n <br />\r\n10,000+ genuine visitors for just $10 <br />\r\nGeo-targeted traffic for your chosen location <br />\r\nScalability available based on your needs <br />\r\nProven to work—we even use this for our SEO clients! <br />\r\n <br />\r\nWant to give it a try? Check out the details here: <br />\r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ <br />\r\n <br />\r\nOr connect instantly on WhatsApp: <br />\r\nhttps://monkeydigital.co/whatsapp-us/ <br />\r\n <br />\r\nLet&#039;s get started today! <br />\r\n <br />\r\nBest, <br />\r\nMike Claude Fischer<br />\r\n <br />\r\nPhone/whatsapp: +1 (775) 314-7914', '2025-07-26 08:01:04'),
(21, 'Maribel Gabriel', 'maribel.gabriel@outlook.com', 'Unlock Evergreen FREE Traffic &amp; Dominate', 'We have a promotional offer for your website xetroot.com.<br />\r\n<br />\r\nUnlimited Evergreen Traffic: Submit up to 30 posts every month, for life, and enjoy a never-ending stream of targeted traffic to your affiliate offers.<br />\r\nLevel the Playing Field: Whether you&#039;re a newbie or a seasoned marketer, our platform gives you the edge you need to succeed.<br />\r\nBuild Your Empire: Effortlessly grow your email list, promote unlimited affiliate products, and drive sales through the roof.<br />\r\nPromote ANYTHING: Review affiliate products, promote your own products, local businesses, social media – the possibilities are endless!<br />\r\nUnleash Powerful Features: Enjoy robust profile features, easy post editing/removal, seamless social sharing, and everything you need to dominate.<br />\r\nThe Ultimate Traffic Weapon: Tap into our unique, high-quality traffic generation engine that works 24/7 on complete autopilot.<br />\r\n<br />\r\nSee it in action: https://goldsolutions.pro/FreePostZone<br />\r\n<br />\r\nYou are receiving this message because we believe our offer may be relevant to you. <br />\r\nIf you do not wish to receive further communications from us, please click here to UNSUBSCRIBE:<br />\r\nhttps://goldsolutions.pro/unsubscribe?domain=xetroot.com<br />\r\nAddress: 209 West Street Comstock Park, MI 49321<br />\r\nLooking out for you, Ethan Parker', '2025-07-31 23:40:26'),
(22, 'Mike Tobias Visser', 'info@digital-x-press.com', 'Add AEO to your SEO strategies today !', 'Hi, <br />\r\nI understand that most website owners struggle grasping that Answer Engine Optimization (AEO) is a long-term game and a well-planned regular commitment. <br />\r\n <br />\r\nThe reality is, very few website owners have the dedication to recognize the gradual yet significant results that can completely boost their digital visibility. <br />\r\n <br />\r\nWith regular search engine updates, a consistent, ongoing approach including Answer Engine Optimization (AEO) is vital for achieving a positive ROI. <br />\r\n <br />\r\nIf you agree this as the best method, collaborate with us! <br />\r\n <br />\r\nDiscover Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ <br />\r\n <br />\r\nChat With Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ <br />\r\n <br />\r\nWe provide remarkable results for your investment, and you will appreciate choosing us as your digital marketing ally. <br />\r\n <br />\r\nBest regards, <br />\r\nDigital X SEO Experts <br />\r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-08-02 15:14:43'),
(23, 'Starseed Council', 'starseed@xn--lertissoire-4eb.com', 'Trying to get in touch', 'Was instructed this the best way to get into contact with Tyree on behalf of the starseed council. You were sent down to Earth for the human experience but there was an anomaly in the system that can&#039;t be corrected. We can&#039;t get the exact date and only that it will happen in 2025. The wars/conflict with India and Pakistan, Ukraine and Russia, Iran and Israel are going to lead to a nuclear war which will be an extinction level event destroying the majority of the population on Earth. In the past this was corrected but too many happening at one time happening at one time is making it impossible to correct. This is disrupting the whole experience and are calling back starseeds to their home planets and dimensions. In certain situations like this, we can pull you out at the last moment or be able to leave anytime you want now being aware after the veil of forgetfulness. Based on the level of the event you can be pulled out prior. Memory purges and alterations can be initiated for the next experience on another planet/dimension or could just choose to go back to the originating dimension or planet that you are originally from. s9d8f7a896ew', '2025-08-04 19:02:36'),
(24, 'Mike Manfred Schneider', 'info@strictlydigital.net', 'Semrush links for xetroot.com', 'Hi there, <br />\r\n <br />\r\nHaving some set of links linking to xetroot.com may result in 0 value or worse for your business. <br />\r\n <br />\r\nIt really isn’t important the total inbound links you have, what is crucial is the total of search terms those domains are optimized for. <br />\r\n <br />\r\nThat is the key factor. <br />\r\nNot the overrated Domain Authority or ahrefs DR score. <br />\r\nThese can be faked easily. <br />\r\nBUT the amount of high-traffic search terms the sites that point to your site rank for. <br />\r\nThat’s the bottom line. <br />\r\n <br />\r\nHave such links redirect to your site and you will ROCK! <br />\r\n <br />\r\nWe are introducing this exclusive offer here: <br />\r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ <br />\r\n <br />\r\nNeed more details, or want clarification, chat with us here: <br />\r\nhttps://www.strictlydigital.net/whatsapp-us/ <br />\r\n <br />\r\nBest regards, <br />\r\nMike Manfred Schneider<br />\r\n <br />\r\nstrictlydigital.net <br />\r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-08-07 10:02:56'),
(25, 'Jill Shank', 'shank.jill59@gmail.com', 'Gets You Traffic From Google, YouTube AND ChatGPT!', 'Hello,<br />\r\n<br />\r\nWe have a promotional offer for your website xetroot.com.<br />\r\n<br />\r\nIf You Want FREE, Targeted Traffic <br />\r\nFrom The TOP 3 Free Traffic Sources, <br />\r\nThen Pay Close Attention...<br />\r\nSee it in action: https://goldsolutions.pro/TrafficSniper<br />\r\n<br />\r\nYou are receiving this message because we believe our offer may be relevant to you. <br />\r\nIf you do not wish to receive further communications from us, please click here to UNSUBSCRIBE:<br />\r\nhttps://goldsolutions.pro/unsubscribe?domain=xetroot.com<br />\r\nAddress: 209 West Street Comstock Park, MI 49321<br />\r\nLooking out for you, Ethan Parker', '2025-08-07 12:17:21'),
(26, 'Mike Daniel Petitson', 'info@speed-seo.net', 'Find xetroot.com SEO Issues totally free', 'Hi, <br />\r\nWorried about hidden SEO issues on your website? Let us help — completely free. <br />\r\nRun a 100% free SEO check and discover the exact problems holding your site back from ranking higher on Google. <br />\r\n <br />\r\nRun Your Free SEO Check Now <br />\r\nhttps://www.speed-seo.net/check-site-seo-score/ <br />\r\n <br />\r\nOr chat with us and our agent will run the report for you: https://www.speed-seo.net/whatsapp-with-us/ <br />\r\n <br />\r\nBest regards, <br />\r\n <br />\r\n <br />\r\nMike Daniel Petitson<br />\r\n <br />\r\nSpeed SEO Digital <br />\r\nEmail: info@speed-seo.net <br />\r\nPhone/WhatsApp: +1 (833) 454-8622', '2025-08-15 05:57:43'),
(27, '888starz_ghea', 'zmptmmurdea@sd123f.tech', '888starz', '888 starz bet &lt;a href=sunnysideups.org&gt;888 starz bet&lt;/a&gt; .', '2025-08-18 03:23:53'),
(28, 'Mike Michael Williams', 'mike@monkeydigital.co', 'Grow Your Website Traffic with Country-Specific Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, <br />\r\n <br />\r\nI wanted to connect with something that could seriously boost your website’s reach. We work with a trusted ad network that allows us to deliver authentic, location-based social ads traffic for just $10 per 10,000 visits. <br />\r\n <br />\r\nThis isn&#039;t fake traffic—it’s engaged traffic, tailored to your chosen market and niche. <br />\r\n <br />\r\nWhat you get: <br />\r\n <br />\r\n10,000+ real visitors for just $10 <br />\r\nGeo-targeted traffic for your chosen location <br />\r\nHigher volumes available based on your needs <br />\r\nProven to work—we even use this for our SEO clients! <br />\r\n <br />\r\nWant to give it a try? Check out the details here: <br />\r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ <br />\r\n <br />\r\nOr ask any questions on WhatsApp: <br />\r\nhttps://monkeydigital.co/whatsapp-us/ <br />\r\n <br />\r\nLooking forward to helping you grow! <br />\r\n <br />\r\nBest, <br />\r\nMike Michael Williams<br />\r\n <br />\r\nPhone/whatsapp: +1 (775) 314-7914', '2025-08-22 14:17:49'),
(29, 'Mike Klaus Petitson', 'info@professionalseocleanup.com', 'Urgent: Toxic Links Found on xetroot.com', 'Hi, <br />\r\nWhile reviewing xetroot.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. <br />\r\n <br />\r\nWe can clean up your link profile and protect your rankings — all for just $5. <br />\r\n <br />\r\nFix it now before Google does: <br />\r\nhttps://www.professionalseocleanup.com/ <br />\r\n <br />\r\nNeed help or questions? Chat here: <br />\r\nhttps://www.professionalseocleanup.com/whatsapp/ <br />\r\n <br />\r\nBest, <br />\r\nMike Klaus Petitson<br />\r\n <br />\r\n+1 (855) 221-7591 <br />\r\ninfo@professionalseocleanup.com', '2025-08-25 04:11:36'),
(30, 'RaymondOveks', 'raymondDomocowl@gmail.com', 'An inventive new system of advertising.', 'Yo! xetroot.com <br />\r\n <br />\r\nDid you know that it is possible to lawfully and successfully send official requests without intermediaries through website contact forms? <br />\r\nWhen such offers are dispatched, we do not use personal information, and submissions are made to securely configured contact forms. <br />\r\nMessages submitted through Contact Forms are considered important, so they usually reach recipients without issue. <br />\r\nGet a free sample and experience how it works. <br />\r\nYou can count on us to transmit up to 50,000 messages without hassle. <br />\r\n <br />\r\nThe cost of sending one million messages is $59. <br />\r\n <br />\r\nThis letter is automatically generated. <br />\r\n <br />\r\nContact us. <br />\r\nTelegram - https://t.me/FeedbackFormEU <br />\r\nWhatsApp - +375259112693 <br />\r\nWhatsApp  https://wa.me/+375259112693 <br />\r\nWe only use chat for communication.', '2025-08-30 10:58:25'),
(31, 'Timothyrhils', 'nomin.momin+334g0@mail.ru', 'Odkwsdjferheejdfehueyidjaswdhuheufhe fjhwegfweuihdwhfi ifhewidjawsjdgewuifhqw', 'Mfwdjwdhefiejfh fhiwuewuoioruiwes jkcsjhcksdlalsdjfhgh ejdowkkDIEWHRUEOFIW JIEWFOKDWDJEWIHFIEWFJEWFJIkhfjejfie efjfwjdfe xetroot.com', '2025-09-11 15:25:47'),
(32, 'Alvinlop', 'bellbrent600@gmail.com', 'Urgently withdraw your earned $3,758,645', 'You registered in our mining affiliate program on January 19, 2021. <br />\r\nYou have accumulated $3,758,645 in your account, but for some reason you have not logged into your personal account since October 17, 2023. <br />\r\nWe closed on August 22, 2025. <br />\r\nIf you want to withdraw your $3,758,645, then pay the withdrawal fee before September 20, 2025, since now all payments to partners are made manually. <br />\r\nYou can pay the commission here: bitcoin:bc1qa5r6cuvqde4kx5m4s3a5mh2j8arkpt0ve5lf69?amount=0.02371&amp;message=Payment%20of%20the%20fee%20for%20the%20payment%20of%20%243%2C758%2C645%2C%20due%20September%2020%2C%202025&amp;time=1757758069&amp;exp=604800 <br />\r\nIn other words, send a withdrawal fee of 0.02371 BTC to a bitcoin wallet: bc1qa5r6cuvqde4kx5m4s3a5mh2j8arkpt0ve5lf69 <br />\r\nAfter payment, $3,758,645 will be credited to your account. <br />\r\nIf you do not pay the commission by September 20, 2025, you will no longer be able to receive your $3,758,645', '2025-09-16 22:41:10'),
(33, 'Robertpiemi', 'test@valuelinksoftware.com', 'SMALL FEE, HUGE POTENTIAL REWARD.', 'iPhone Up for Grabs? Yes, Really! https://telegra.ph/Win-iPhones-Samsung-09-18-1608?1c5p0d3w3n9t8mi', '2025-09-19 02:49:11'),
(34, 'Mike Swen Wilson', 'mike@monkeydigital.co', 'Grow Your Website Traffic with Geo-Targeted Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, <br />\r\n <br />\r\nI wanted to reach out with something that could seriously improve your website’s visitor count. We work with a trusted ad network that allows us to deliver authentic, location-based social ads traffic for just $10 per 10,000 visits. <br />\r\n <br />\r\nThis isn&#039;t bot traffic—it’s engaged traffic, tailored to your preferred location and niche. <br />\r\n <br />\r\nWhat you get: <br />\r\n <br />\r\n10,000+ high-quality visitors for just $10 <br />\r\nLocalized traffic for multiple regions <br />\r\nHigher volumes available based on your needs <br />\r\nUsed by marketers—we even use this for our SEO clients! <br />\r\n <br />\r\nInterested? Check out the details here: <br />\r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ <br />\r\n <br />\r\nOr ask any questions on WhatsApp: <br />\r\nhttps://monkeydigital.co/whatsapp-us/ <br />\r\n <br />\r\nLooking forward to getting you more traffic! <br />\r\n <br />\r\nBest, <br />\r\nMike Swen Wilson<br />\r\n <br />\r\nPhone/whatsapp: +1 (775) 314-7914', '2025-09-19 05:07:52'),
(35, 'Mike Milan Dupont', 'info@professionalseocleanup.com', 'Fix August Google Spam update ranking problems for free', 'Hi, <br />\r\nWhile reviewing xetroot.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. <br />\r\n <br />\r\nFix it now: <br />\r\nhttps://www.professionalseocleanup.com/ <br />\r\n <br />\r\nNeed help or questions? Chat here: <br />\r\nhttps://www.professionalseocleanup.com/whatsapp/ <br />\r\n <br />\r\nBest, <br />\r\nMike Milan Dupont<br />\r\n <br />\r\n+1 (855) 221-7591 <br />\r\ninfo@professionalseocleanup.com', '2025-09-20 04:20:27'),
(36, 'Isaacgor', 'sitifahturrifa@gmail.com', 'REWARD YOURSELF WITH THE CHANCE TO WIN AN S24 ULTRA.', 'Win an iPhone 16 Pro and track it with your code. https://telegra.ph/Win-iPhones-Samsung-09-18-2068?8c7k6h4w6x8tx3o <br />\r\nThe Galaxy S24 Ultra is your perfect style statement. https://telegra.ph/Win-iPhones-Samsung-09-18-3087?8d5i0h4w3m0f5l6 <br />\r\nWIN THE PHONE EVERYONE IS TALKING ABOUT: IPHONE 16 PRO. https://telegra.ph/Win-iPhones-Samsung-09-18-1223?2c6o6s5p4y5s5my <br />\r\nThe S24 Ultra is the all-rounder champion for any winner. https://telegra.ph/Win-iPhones-Samsung-09-18-1462?3e4i9s5o5t5rajo <br />\r\nTHE IPHONE 16 PRO IS CALLING. WILL YOU ANSWER? https://telegra.ph/Win-iPhones-Samsung-09-18-2271?1d7i9s3t4v5rcqu', '2025-09-20 20:35:39'),
(37, 'Isaacgor', 'Dadaabdul7921@gmail.com', 'Ready to dominate the giveaway and win an S24 Ultra?', 'CLAIM YOUR OPPORTUNITY TO WIN BEFORE BOXES RUN OUT. https://telegra.ph/Win-iPhones-Samsung-09-18-2996?0d7g9k3i3v6yyj3 <br />\r\nTHE IPHONE 16 PRO IS PURE PERFORMANCE, DELIVERED TO YOUR DOOR. https://telegra.ph/Win-iPhones-Samsung-09-18-2132?1r1t6k2w5q0rjli <br />\r\nWin an iPhone 16 Pro and unleash your productivity. https://telegra.ph/Win-iPhones-Samsung-09-18-2296?1s1o0h4o5b7dsg1 <br />\r\nWIN AN S24 ULTRA FOR LESS THAN THE PRICE OF LUNCH. https://telegra.ph/Win-iPhones-Samsung-09-18-154?4w5l6h1q4y6sckt <br />\r\nWIN THE PHONE EVERYONE IS TALKING ABOUT: IPHONE 16 PRO. https://telegra.ph/Win-iPhones-Samsung-09-18-2709?6x5p7g2q4y0top5', '2025-09-22 20:04:13'),
(38, 'Isaacgor', 'cyung@gmx.de', 'SEHR SCHONE MADCHEN, DIE NUR HIER NACH SCHNELLEM SEX SUCHEN', 'Private Madchen lieben jeden Sex auf dieser Website http://img1.static.reweb.io/tiny/0/0/telegra.ph%2FOnline-Dating-f%25C3%25BCr-Sex-09-23%3F9211', '2025-09-23 23:19:44'),
(39, 'Isaacgor', 'audages@gmail.com', 'BEAUTIFUL GIRLS ARE LOOKING FOR QUICK SEX ONLY ON THIS SITE', 'VERY SEXY WOMEN LOOKING FOR ONE-TIME SEX ONLY ON THIS SITE https://s.gum.fm/s-627960e61ad53a86b44420f8/telegra.ph%2FOnline-dating-for-sex-09-24%3F8762', '2025-09-25 06:09:33'),
(40, 'Isaacgor', 'serenaturner91@gmail.com', 'Very depraved girls want sex with you only on this site', 'Sexy women looking for one-time sex only on this site http://nks.com.ua/bitrix/rk.php?goto=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F9755', '2025-09-26 17:29:06'),
(41, 'Mike Jan Hoffmann', 'info@digital-x-press.com', 'Add AEO to your SEO strategies today !', 'Hi, <br />\r\nI recognize that many businesses struggle understanding that organic ranking growth is a continuous effort and a strategically planned regular commitment. <br />\r\n <br />\r\nUnfortunately, very few marketers have the willingness to recognize the incremental yet impactful improvements that can completely change their online presence. <br />\r\n <br />\r\nWith regular search engine updates, a reliable, long-term strategy including Answer Engine Optimization (AEO) is critical for getting a profitable outcome. <br />\r\n <br />\r\nIf you see this as the ideal strategy, work with us! <br />\r\n <br />\r\nCheck out Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ <br />\r\n <br />\r\nChat With Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ <br />\r\n <br />\r\nWe deliver remarkable outcomes for your budget, and you will value choosing us as your growth partner. <br />\r\n <br />\r\nKind regards, <br />\r\nDigital X SEO Experts <br />\r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-09-26 21:27:25'),
(42, 'Isaacgor', 'markiegarcia1783@gmail.com', 'Very attractive women looking for quick sex only on this site', 'Very depraved women are looking for quick sex only on this site https://www.pgdebrug.nl/?show&amp;url=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F2876', '2025-09-28 04:40:43'),
(43, 'Isaacgor', 's.elsby@sky.com', 'BEAUTIFUL GIRLS ARE LOOKING FOR QUICK SEX ONLY ON THIS DATING SITE', 'Very beautiful women meet for sex only here https://sso.qoo-app.com/logout?return=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F6012', '2025-09-29 18:41:56'),
(44, 'Mike Felix Meyer', 'info@strictlydigital.net', 'Semrush links for xetroot.com', 'Greetings, <br />\r\n <br />\r\nHaving some collection of links pointing to xetroot.com may result in zero worth or harmful results for your site. <br />\r\n <br />\r\nIt really doesn’t matter how many backlinks you have, what is crucial is the number of keywords those platforms are optimized for. <br />\r\n <br />\r\nThat is the critical factor. <br />\r\nNot the overrated Domain Authority or ahrefs DR score. <br />\r\nThat anyone can do these days. <br />\r\nBUT the number of Google-ranked terms the sites that send backlinks to you have. <br />\r\nThat’s it. <br />\r\n <br />\r\nMake sure these backlinks link to your domain and you will ROCK! <br />\r\n <br />\r\nWe are offering this powerful offer here: <br />\r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ <br />\r\n <br />\r\nNeed more details, or need more information, reach out here: <br />\r\nhttps://www.strictlydigital.net/whatsapp-us/ <br />\r\n <br />\r\nBest regards, <br />\r\nMike Felix Meyer<br />\r\n <br />\r\nstrictlydigital.net <br />\r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-10-05 14:52:15'),
(45, 'Mike Pascal Thomas', 'info@professionalseocleanup.com', 'Fix August Google Spam update ranking problems for free', 'Hi, <br />\r\nWhile reviewing xetroot.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. <br />\r\n <br />\r\nFix it now: <br />\r\nhttps://www.professionalseocleanup.com/ <br />\r\n <br />\r\nNeed help or questions? Chat here: <br />\r\nhttps://www.professionalseocleanup.com/whatsapp/ <br />\r\n <br />\r\nBest, <br />\r\nMike Pascal Thomas<br />\r\n <br />\r\n+1 (855) 221-7591 <br />\r\ninfo@professionalseocleanup.com', '2025-10-15 16:13:19'),
(46, 'Emmaboory', 'isabellaSmort827@yahoo.com', 'Your site got me curious', 'Hey, I just stumbled onto your site… are you always this good at catching attention, or did you make it just for me? Write to me on this website --- rb.gy/3pma6x?boory  ---  my username is the same, I&#039;ll be waiting.', '2025-10-16 04:47:49'),
(47, 'AnthonyNub', 'oscarglean1843@gmail.com', 'Win a Prize Worth Up to $100,000.77!', 'iPhone 17, gaming laptops, gift cards, crypto &amp; more! <br />\r\nJoin now: https://telegra.ph/Get-a-gift-worth-up-to-10000077-10-23-4934', '2025-10-24 01:48:08'),
(48, 'Mike Tim Mercier', 'info@digital-x-press.com', 'Add AEO to your SEO strategies today !', 'Hi, <br />\r\nI realize that some companies struggle grasping that Answer Engine Optimization (AEO) is a gradual process and a carefully organized regular commitment. <br />\r\n <br />\r\nSadly, very few businesses have the patience to wait for the gradual yet significant improvements that can completely change their online presence. <br />\r\n <br />\r\nWith Google’s evolving algorithms, a consistent, long-term strategy including Answer Engine Optimization (AEO) is essential for securing a positive ROI. <br />\r\n <br />\r\nIf you recognize this as the ideal approach, work with us! <br />\r\n <br />\r\nCheck out Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ <br />\r\n <br />\r\nReach Out on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ <br />\r\n <br />\r\nWe offer exceptional outcomes for your budget, and you will enjoy choosing us as your growth partner. <br />\r\n <br />\r\nKind regards, <br />\r\nDigital X SEO Experts <br />\r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-10-25 23:54:12'),
(49, 'Emmaboory', 'emmaSmort612@hotmail.com', 'Your site got me curious', 'Hey, I just stumbled onto your site… are you always this good at catching attention, or did you make it just for me? Write to me on this website ---  rb.gy/ydlgvk?boory  ---  my username is the same, I&#039;ll be waiting.', '2025-10-29 20:33:45'),
(50, 'Muhammad Saif', 'xiaomidanger@gmail.com', 'Request for guidance', 'My name is Saif, and I am currently a student pursuing a BSIT degree. For my final year project, I have chosen to work on a hyper local services provided network with dynamic pricing.<br />\r\n<br />\r\nI would be very grateful if you could kindly provide me with the complete project along with the source code. Your support will be highly appreciated.', '2025-10-31 16:55:44'),
(51, 'Muhammad Saif', 'xiaomidanger@gmail.com', 'Request for guidance', 'My name is Saif, and I am currently a student pursuing a BSIT degree. For my final year project, I have chosen to work on a hyper local services provided network with dynamic pricing.<br />\r\n<br />\r\nI would be very grateful if you could kindly provide me with the complete project along with the source code. Your support will be highly appreciated.', '2025-10-31 16:55:46'),
(52, 'Oliviaboory', 'isabellaSmort347@yahoo.com', 'Get Noticed by Millions Online', 'If you&#039;re looking to expand your audience and connect with like-minded individuals, consider promoting your site on our popular dating platform, --- rb.gy/34p7i3?boory. With millions of active users worldwide, it&#039;s the perfect place to find meaningful relationships or casual encounters.', '2025-11-05 04:49:09'),
(53, 'Esteham Hasan', 'eshasan1287005@gmail.com', 'test', 'test', '2025-11-08 03:48:42'),
(54, 'Esteham Hasan', 'eshasan1287005@gmail.com', 'test', 'test', '2025-11-08 03:52:56'),
(55, 'Esteham Hasan', 'eshasan1287005@gmail.com', 'test', 'test', '2025-11-08 03:53:16');

-- --------------------------------------------------------

--
-- Table structure for table `modify`
--

CREATE TABLE `modify` (
  `id` int(11) NOT NULL,
  `blog_id` int(11) NOT NULL,
  `modify_date` datetime NOT NULL DEFAULT current_timestamp(),
  `total_modify` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `portfolio`
--

CREATE TABLE `portfolio` (
  `id` int(11) NOT NULL,
  `port_url` varchar(255) NOT NULL,
  `port_name` varchar(255) NOT NULL,
  `port_desc` longtext NOT NULL,
  `port_cat` varchar(255) NOT NULL,
  `port_uploaded_name` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolio`
--

INSERT INTO `portfolio` (`id`, `port_url`, `port_name`, `port_desc`, `port_cat`, `port_uploaded_name`, `created_at`) VALUES
(25, 'https://aviation.xetroot.com', 'Xet Aviation', 'Aviation is a custom dynamic website developed using core PHP. The site is designed to showcase aviation-related content with a focus on performance, clean UI, and responsive layout. It features server-side rendering, reusable PHP components, and a modula', 'PHP,Html', 'port_6863884e325360.39743401.gif', '2025-07-01 13:03:42'),
(26, 'https://eshop.xetroot.com/', 'Xetshop', 'eShop is a fully custom e-commerce website developed using core PHP. The platform includes essential e-commerce features such as product listing, cart management, order processing, and user authentication. It is designed with a clean interface and optimized for performance, providing a smooth shopping experience without relying on any external CMS or framework.', 'PHP,Html', 'port_6864cf4e4cab7.gif', '2025-07-02 12:15:38'),
(27, 'https://xetout.xetroot.com/', 'Xetout', 'Xetout is a fully custom WordPress theme that I designed and developed from scratch. Built with Bootstrap for responsive design, it follows WordPress best practices to ensure clean, efficient code. The theme is lightweight, SEO-friendly, and offers a smooth, user-friendly experience across all devices.', 'Wordpress', 'port_687b5b372803f0.15989271.gif', '2025-07-19 08:45:43'),
(28, 'https://xetlab.xetroot.com/', 'Xetlab', 'Xelab is a customized WordPress website built using the Astra theme as a base. I tailored the design and layout to match specific client or project needs, optimizing the theme with custom sections, styling, and performance enhancements. The site maintains Astra’s lightweight structure while offering a unique and engaging user experience.', 'wordpress', 'port_687b5dedbf38c4.64295480.gif', '2025-07-19 08:57:17'),
(29, 'https://kamla.xetroot.com/', 'Xetocal Service', 'Kamla – Powered by Xetroot is a dedicated local service provider platform designed to connect communities with essential home and business services. Built with a user-friendly interface and efficient service request management, Kamla simplifies how customers discover, book, and manage services ranging from repairs and maintenance to professional and technical support. Whether you’re a homeowner seeking quick assistance or a business needing reliable local solutions, Kamla delivers speed, transparency, and convenience—all powered by the innovative tech of Xetroot.', 'React , php', 'port_68963558ab53b4.18044024.gif', '2025-08-08 17:35:20'),
(30, 'https://eland.xetroot.com/', 'XetLand', 'A modern portal for land services—apply for Khatian/Mouza maps, submit mutation requests, pay fees and land tax, and track everything online.  About / Overview  eLand is a modern, citizen-friendly portal for managing land services online. Residents can apply for Khatian and Mouza maps, submit mutation applications, register and pay Land Development Tax (LDT), and securely download invoices and issued documents—all from one place. The platform supports Bangla and English, offers guided smart forms with Division/District/Upazila/Mouza selection, and lets users upload required documents and complete KYC.  Real-time status tracking, payment options such as bKash, Nagad, and card/bank, and clear receipts keep the process simple and transparent. An integrated admin dashboard helps officials review, assign to AC (Land), and approve or reject applications efficiently. Built by Xetroot, eLand brings end-to-end land services to your browser with speed, security, and clarity.', 'Laravel,React', 'port_68f3ea5db50ea8.19609224.gif', '2025-10-18 19:28:29'),
(31, 'https://hospital.xetroot.com/', 'Hospital Management', 'Xetroot Hospital is an online healthcare portal designed to deliver comprehensive medical services from the comfort of your home. With user-friendly access to virtual consultations, expert doctors across specialties, and streamlined appointment booking, Xetroot Hospital aims to make quality healthcare accessible and convenient. The platform supports secure patient-data management, digital prescriptions, and a holistic approach to wellness—allowing you to focus on getting well without the usual hassles of visiting a clinic.', 'Laravel,VUE3', 'port_69077469b79f98.98079195.gif', '2025-11-02 15:10:33');

-- --------------------------------------------------------

--
-- Table structure for table `subscribe`
--

CREATE TABLE `subscribe` (
  `id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `thumbnail`
--

CREATE TABLE `thumbnail` (
  `id` int(11) NOT NULL,
  `blog_id` int(11) NOT NULL,
  `thumb_name` varchar(255) NOT NULL,
  `thumb_uploaded_name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `thumbnail`
--

INSERT INTO `thumbnail` (`id`, `blog_id`, `thumb_name`, `thumb_uploaded_name`, `created_at`) VALUES
(27, 34, 'jullvern-1751082570-b7f6235_xlarge.jpg', 'thumb_68623be4cc62b.jpg', '2025-06-30 07:25:24'),
(28, 35, 'Gemini_Generated_Image_u3uq3vu3uq3vu3uq.jpg', 'thumb_687d4dee356e8.jpg', '2025-07-20 20:13:34'),
(29, 36, '20250723_0013_Cybersecurity\'s Future Unveiled_simple_compose_01k0sn8kzaf76sgedjm5ansmbg.png', 'thumb_687fda92de572.png', '2025-07-22 18:22:56'),
(30, 37, 'Gemini_Generated_Image_ckfbunckfbunckfb.png', 'thumb_68908e04f1f21.png', '2025-07-31 19:55:25');

-- --------------------------------------------------------

--
-- Table structure for table `views`
--

CREATE TABLE `views` (
  `id` int(11) NOT NULL,
  `blog_id` int(11) NOT NULL,
  `total_view` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `views`
--

INSERT INTO `views` (`id`, `blog_id`, `total_view`) VALUES
(26, 34, 841),
(27, 35, 833),
(28, 36, 581),
(29, 37, 529);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `name` (`username`) USING BTREE;

--
-- Indexes for table `blog`
--
ALTER TABLE `blog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_id` (`blog_id`);

--
-- Indexes for table `blog_description`
--
ALTER TABLE `blog_description`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_id` (`blog_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cat_name` (`cat_name`);

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_comment_blog` (`blog_id`);

--
-- Indexes for table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modify`
--
ALTER TABLE `modify`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_modify_blog` (`blog_id`);

--
-- Indexes for table `portfolio`
--
ALTER TABLE `portfolio`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribe`
--
ALTER TABLE `subscribe`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `thumbnail`
--
ALTER TABLE `thumbnail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_id` (`blog_id`);

--
-- Indexes for table `views`
--
ALTER TABLE `views`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_views_blog` (`blog_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `blog`
--
ALTER TABLE `blog`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `blog_comments`
--
ALTER TABLE `blog_comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `blog_description`
--
ALTER TABLE `blog_description`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `message`
--
ALTER TABLE `message`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `modify`
--
ALTER TABLE `modify`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `portfolio`
--
ALTER TABLE `portfolio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `subscribe`
--
ALTER TABLE `subscribe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `thumbnail`
--
ALTER TABLE `thumbnail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `views`
--
ALTER TABLE `views`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD CONSTRAINT `blog_comments_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_description`
--
ALTER TABLE `blog_description`
  ADD CONSTRAINT `blog_description_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `modify`
--
ALTER TABLE `modify`
  ADD CONSTRAINT `modify_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `thumbnail`
--
ALTER TABLE `thumbnail`
  ADD CONSTRAINT `thumbnail_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `views`
--
ALTER TABLE `views`
  ADD CONSTRAINT `views_ibfk_1` FOREIGN KEY (`blog_id`) REFERENCES `blog` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
