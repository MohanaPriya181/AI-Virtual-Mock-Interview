-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Dec 05, 2025 at 05:05 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mock_interview`
--

-- --------------------------------------------------------

--
-- Table structure for table `ai_answers`
--

CREATE TABLE `ai_answers` (
  `id` int(11) NOT NULL,
  `question_text` text NOT NULL,
  `correct_answer` text NOT NULL,
  `difficulty` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_answers`
--

INSERT INTO `ai_answers` (`id`, `question_text`, `correct_answer`, `difficulty`) VALUES
(1, 'What is the difference between compilation and interpretation?', 'Compilation translates source code into machine code creating an executable file. Interpretation translates and executes code line by line without an executable.', 'Medium'),
(2, 'Explain the concept of polymorphism.', 'Polymorphism allows objects of different classes to be treated as objects of a common superclass, enabling method overriding.', 'Medium'),
(3, 'Define encapsulation and give an example.', 'Encapsulation bundles data and methods in a class, restricting direct data access. Example: class with private data and public methods.', 'Hard'),
(4, 'What is an abstract class, and how is it different from an interface?', 'An abstract class can\'t be instantiated and can have abstract and concrete methods. An interface only has method signatures without implementations.', 'Medium'),
(5, 'Describe the principles of Object-Oriented Programming (OOP).', 'OOP principles include encapsulation, inheritance, polymorphism, and abstraction, promoting organized and maintainable code.', 'Medium'),
(6, 'What is the purpose of a constructor?', 'A constructor initializes object properties upon class instantiation, ensuring a well-defined state.', 'Medium'),
(7, 'Explain the difference between stack and heap memory.', 'Stack memory stores local variables and function calls; heap memory is for dynamic allocation. Stack operates in LIFO, heap managed manually or by garbage collection.', 'Medium'),
(8, 'What is a design pattern, and can you name a few?', 'Design patterns are solutions to common design problems. Examples: Singleton, Factory, Observer, MVC.', 'Medium'),
(9, 'Define the term \"DRY\" in software development.', 'DRY (Don\'t Repeat Yourself) advocates for avoiding code duplication by reusing existing code.', 'Medium'),
(10, 'What is the SOLID principle?', 'SOLID represents five design principles for OOP: Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion.', 'Hard'),
(11, 'What is the difference between an array and a linked list?', 'An array has fixed size and stores elements in contiguous memory; a linked list consists of nodes with data and references, allowing dynamic size.', 'Easy'),
(12, 'Explain the time complexity of an algorithm.', 'Time complexity measures the time an algorithm takes relative to its input size, expressed in Big O notation.', 'Hard'),
(13, 'Describe the difference between a binary search tree and a hash table.', 'A binary search tree is hierarchical, maintaining order; a hash table maps keys to values for fast retrieval, without maintaining order.', 'Medium'),
(14, 'What is a linked list and how does it work?', 'A linked list is a series of nodes each containing data and a reference to the next node, allowing dynamic memory allocation and efficient insertions/deletions.', 'Medium'),
(15, 'Explain the concept of recursion.', 'Recursion is when a function calls itself to solve subproblems, with a base case to terminate recursion.', 'Medium'),
(16, 'What is Big O notation, and why is it important?', 'Big O notation describes the upper bound of algorithm time complexity, important for comparing efficiency and growth rates.', 'Medium'),
(17, 'How do you perform a binary search on a sorted array?', 'Binary search divides the search interval in half, repeatedly comparing the middle element to the target.', 'Hard'),
(18, 'Discuss the advantages and disadvantages of different sorting algorithms.', 'Sorting algorithms vary in time/space complexity and stability. Quick Sort and Merge Sort are fast but more complex; Insertion and Bubble Sort are simple but slower.', 'Medium'),
(19, 'Explain how a hash table works.', 'A hash table uses a hash function to map keys to values in an array, allowing fast O(1) access.', 'Medium'),
(20, 'What is dynamic programming?', 'Dynamic programming solves complex problems by dividing them into smaller subproblems, avoiding redundant calculations.', 'Hard'),
(21, 'What is the difference between Java and JavaScript?', 'Java is a compiled, statically-typed language used for server-side, mobile, and desktop apps. JavaScript is an interpreted, dynamically-typed language for web development.', 'Medium'),
(22, 'Describe the MVC architectural pattern.', 'MVC divides an application into Model (data), View (UI), and Controller (input handling), promoting separation of concerns.', 'Medium'),
(23, 'What is a RESTful API?', 'RESTful API is a web service implementation using HTTP methods to perform CRUD operations on resources, adhering to stateless, client-server architecture.', 'Medium'),
(24, 'Explain the use of \"this\" keyword in JavaScript.', '\"this\" in JavaScript refers to the execution context, varying based on function calling, global scope, or event handlers.', 'Medium'),
(25, 'What is a closure in programming?', 'A closure is a function with access to its outer scope variables even after the outer function has executed.', 'Medium'),
(26, 'What are the differences between Python 2 and Python 3?', 'Python 3 has print as a function, true division, Unicode support by default, and different syntax for exceptions, unlike Python 2.', 'Medium'),
(27, 'Discuss the role of a package manager like npm or pip.', 'Package managers manage installation, update, and dependency resolution of libraries, simplifying library management in development.', 'Hard'),
(28, 'Explain the concept of multi-threading in Java.', 'Multi-threading in Java allows concurrent execution of multiple threads, improving application responsiveness and performance.', 'Medium'),
(29, 'What is a Singleton pattern?', 'Singleton ensures a class has only one instance and provides a global access point to it, useful for shared resources.', 'Medium'),
(30, 'What is a virtual function in C++?', 'Virtual functions in C++ allow derived classes to override them, enabling runtime polymorphism and dynamic method dispatch.', 'Medium'),
(31, 'What is a database index, and why is it important?', 'A database index speeds up data retrieval, similar to a book\'s index, improving query performance.', 'Medium'),
(32, 'Explain the differences between SQL and NoSQL databases.', 'SQL databases use structured query language with a predefined schema; NoSQL databases store schema-less data with flexible models.', 'Medium'),
(33, 'What is a foreign key in a database?', 'A foreign key links two tables by referring to the primary key in another table, ensuring referential integrity.', 'Medium'),
(34, 'Describe the ACID properties in database transactions.', 'ACID: Atomicity (indivisible transactions), Consistency (consistent state transitions), Isolation (independent transactions), Durability (persisted changes).', 'Hard'),
(35, 'How do you optimize a SQL query for better performance?', 'Optimize using indexes, efficient SQL, limiting data retrieval, analyzing query performance, and considering denormalization.', 'Easy'),
(36, 'What is normalization in database design?', 'Normalization organizes data into separate tables to reduce redundancy and improve integrity, following normalization forms.', 'Hard'),
(37, 'Explain the difference between INNER JOIN and LEFT JOIN in SQL.', 'INNER JOIN returns matching rows from both tables; LEFT JOIN returns all rows from the left table and matching rows from the right.', 'Medium'),
(38, 'What is a stored procedure, and when would you use one?', 'Stored procedures are precompiled SQL statements for data manipulation and logic, used for repetitive tasks and improving performance.', 'Medium'),
(39, 'What is database denormalization, and when is it appropriate?', 'Denormalization introduces redundancy for performance, useful in read-heavy scenarios at the expense of storage and complexity.', 'Medium'),
(40, 'Discuss the advantages and disadvantages of using an ORM tool.', 'ORM simplifies database interactions and is language-agnostic. It can introduce performance overhead and may limit database features.', 'Medium'),
(41, 'What is the Document Object Model (DOM)?', 'The DOM is a tree-like representation of a web page\'s structure, allowing manipulation of content, structure, and style via programming languages.', 'Hard'),
(42, 'Explain the difference between HTTP and HTTPS.', 'HTTP is an unsecured data transmission protocol; HTTPS is secure, encrypting data in transit using SSL/TLS.', 'Medium'),
(43, 'What is CORS (Cross-Origin Resource Sharing)?', 'CORS is a security measure allowing or restricting resources requested from another domain, managed via HTTP headers.', 'Medium'),
(44, 'Describe the purpose of a web server like Apache or Nginx.', 'Web servers handle HTTP requests, serve content, manage security, routing, and can act as reverse proxies for application servers.', 'Medium'),
(45, 'What is a cookie, and how does it work?', 'Cookies are data stored on the user\'s computer by the web server, sent with HTTP requests for session management, tracking, and storing preferences.', 'Hard'),
(46, 'What is a session in web development?', 'A session maintains stateful information across multiple HTTP requests, typically for user authentication and data storage.', 'Medium'),
(47, 'Explain the concept of responsive web design.', 'Responsive design ensures web content functions across different devices and screen sizes, using CSS media queries and flexible layouts.', 'Medium'),
(48, 'Describe the differences between GET and POST requests.', 'GET requests retrieve data and include parameters in the URL; POST requests send data to the server, encapsulating data in the request body.', 'Medium'),
(49, 'What is the importance of SEO in web development?', 'SEO enhances a website\'s visibility in search engine results, improving organic traffic and user reach through optimized content and structure.', 'Medium'),
(50, 'How does a web browser render a web page?', 'Browsers parse HTML to create a DOM, fetch resources, build a rendering tree, apply CSS, calculate layout, and paint the page on the screen.', 'Medium'),
(51, 'What is unit testing, and why is it important?', 'Unit testing evaluates individual code components, ensuring correctness and facilitating early defect detection.', 'Medium'),
(52, 'Explain the difference between black-box and white-box testing.', 'Black-box tests functionality without internal code knowledge; white-box tests internal code logic and structure.', 'Hard'),
(53, 'What is regression testing?', 'Regression testing ensures new code changes don\'t break existing features, maintaining functionality over updates.', 'Easy'),
(54, 'Describe the purpose of code reviews.', 'Code reviews identify defects, improve quality, enforce standards, and facilitate knowledge sharing.', 'Hard'),
(55, 'What is continuous integration (CI) and continuous delivery (CD)?', 'CI involves frequent code integration and testing; CD extends CI by deploying changes to production automatically after testing.', 'Medium'),
(56, 'Explain the concept of code coverage in testing.', 'Code coverage measures the extent of code tested, assessing test thoroughness and identifying untested areas.', 'Medium'),
(57, 'What is a test case and how do you write one?', 'A test case outlines test conditions, inputs, and expected results, structured with objective, steps, and documentation.', 'Medium'),
(58, 'What is load testing, and why is it necessary?', 'Load testing evaluates system performance under expected load conditions, identifying bottlenecks and scalability issues.', 'Medium'),
(59, 'Describe the differences between manual and automated testing.', 'Manual testing is human-driven; suitable for exploratory and UX testing. Automated testing uses tools for repetitive tasks; suitable for regression and performance testing.', 'Hard'),
(60, 'What is a bug tracking system?', 'A bug tracking system logs, manages, and resolves issues in software development, ensuring systematic problem handling.', 'Medium'),
(61, 'What is Git, and how does it work?', 'Git is a distributed version control system for tracking changes in source code, allowing collaborative work and branch management.', 'Medium'),
(62, 'Explain the difference between Git and SVN (Subversion).', 'Git is distributed, with local repository copies; SVN is centralized, requiring network connectivity for repository access.', 'Hard'),
(63, 'What is a merge conflict, and how do you resolve it in Git?', 'Merge conflicts occur when changes in different branches clash. Resolve by manually editing files and committing the result.', 'Medium'),
(64, 'Describe the purpose of branching in version control.', 'Branching isolates development work without affecting other parts of the repository, aiding in feature development and experimentation.', 'Medium'),
(65, 'What is a pull request (PR), and how does it work?', 'A PR is a request to merge code from one branch to another, facilitating code review and discussion before integration.', 'Medium'),
(66, 'How do you handle code conflicts in a team project?', 'Resolve code conflicts through communication, careful review, manual merging, testing, and documenting resolutions.', 'Medium'),
(67, 'What is code refactoring, and why is it important?', 'Refactoring improves code structure and readability without altering functionality, enhancing maintainability and quality.', 'Medium'),
(68, 'Explain the role of Git branching strategies like GitFlow.', 'GitFlow organizes branches and releases, defining naming conventions and branch purposes for structured and organized development.', 'Medium'),
(69, 'What is Git rebase, and when would you use it?', 'Git rebase re-applies commits onto another base for a cleaner history. Use with caution to maintain a linear project history.', 'Hard'),
(70, 'Discuss the advantages of distributed version control systems.', 'Distributed systems allow offline work, flexible branching/merging, faster operations, redundancy, and collaborative workflows.', 'Medium'),
(71, 'Describe the concept of microservices architecture.', 'Microservices architecture consists of small, independent services communicating via APIs, each responsible for specific functionality, promoting scalability and maintenance.', 'Medium'),
(72, 'What is a load balancer, and why is it used in web applications?', 'A load balancer distributes incoming traffic across servers, ensuring resource efficiency, fault tolerance, and high availability.', 'Medium'),
(73, 'Explain the importance of caching in web applications.', 'Caching stores frequently accessed data for faster retrieval, reducing backend load, improving performance, and enhancing user experience.', 'Medium'),
(74, 'What is a CDN (Content Delivery Network)?', 'A CDN is a network of servers for delivering content efficiently to users based on geographic proximity, reducing latency and load times.', 'Medium'),
(75, 'Discuss the pros and cons of monolithic vs. microservices architecture.', 'Monolithic is simple but less scalable; microservices offer scalability and flexibility but are complex to manage.', 'Medium'),
(76, 'What is a stateless vs. stateful service?', 'Stateless services don\'t retain client data between requests; stateful services maintain client state, useful for sessions and transactions.', 'Hard'),
(77, 'Explain the concept of CAP theorem in distributed systems.', 'The CAP theorem states that in a distributed system, you cannot simultaneously guarantee Consistency, Availability, and Partition Tolerance at all times.', 'Easy'),
(78, 'How do you ensure data consistency in a distributed database?', 'Ensure consistency using strong consistency models, two-phase commits, optimistic concurrency control, and conflict resolution strategies.', 'Hard'),
(79, 'Describe the role of a reverse proxy in a web application.', 'A reverse proxy routes client requests to appropriate servers, providing load balancing, SSL termination, caching, and security.', 'Medium'),
(80, 'What is a message broker, and when would you use one?', 'A message broker facilitates communication in distributed systems through asynchronous messaging, used in event-driven architectures and high-volume scenarios.', 'Medium'),
(81, 'What is SQL injection, and how can it be prevented?', 'SQL injection exploits vulnerabilities to execute malicious SQL. Prevent with parameterized queries, input validation, and least privilege access.', 'Medium'),
(82, 'Explain the concept of Cross-Site Scripting (XSS).', 'XSS injects malicious scripts into web apps, executed by users\' browsers. Prevent with input validation, output encoding, and CSP.', 'Medium'),
(83, 'What is two-factor authentication (2FA)?', '2FA adds extra security by requiring two verification forms: something known (password) and something possessed (device).', 'Hard'),
(84, 'Describe the process of password hashing and salting.', 'Hashing transforms passwords into hashes using algorithms; salting adds randomness, enhancing security against attacks.', 'Medium'),
(85, 'What is OAuth, and how does it work?', 'OAuth allows third-party app access to user data without exposing credentials, using access tokens for authorization.', 'Medium'),
(86, 'How do you protect against session fixation attacks?', 'Protect by regenerating session IDs post-authentication, using unpredictable IDs, and tying IDs to user authentication.', 'Medium'),
(87, 'Explain the principles of least privilege and defense in depth.', 'Least privilege limits access rights; defense in depth layers security. Both minimize attack surfaces and provide redundancy.', 'Hard'),
(88, 'What is a DDoS (Distributed Denial of Service) attack?', 'A DDoS attack overwhelms a target with traffic, causing unavailability. Mitigate with DDoS protection, rate limiting, and traffic analysis.', 'Medium'),
(89, 'How can you secure sensitive data in a mobile app?', 'Secure data by encrypting at rest and in transit, using secure authentication, and following best practices.', 'Medium'),
(90, 'Discuss the importance of security in API design.', 'API security is vital to protect data and prevent unauthorized access, using authentication, validation, rate limiting, and encryption.', 'Medium'),
(91, 'What is Docker, and how does it work?', 'Docker is a containerization platform packaging applications with dependencies, ensuring consistent environments across systems.', 'Medium'),
(92, 'Explain the concept of container orchestration.', 'Container orchestration automates deployment, scaling, and management of containers, optimizing resource use and handling failures.', 'Medium'),
(93, 'What is Kubernetes, and why is it popular in container management?', 'Kubernetes is an open-source container orchestration platform automating deployment and management, known for its scalability and community support.', 'Medium'),
(94, 'Describe the process of continuous integration and continuous delivery (CI/CD).', 'CI/CD automates build, test, and deployment processes, delivering code changes rapidly and reliably to production.', 'Hard'),
(95, 'What is infrastructure as code (IaC)?', 'IaC manages infrastructure using code, ensuring consistency, automation, and version control in deployments.', 'Easy'),
(96, 'How do you monitor the performance of a web application?', 'Monitor using tools to collect and analyze data on response times, resource utilization, error rates, and user experience.', 'Hard'),
(97, 'Discuss the importance of automated testing in CI/CD pipelines.', 'Automated testing in CI/CD ensures code changes are defect-free, enhancing reliability and speeding up delivery.', 'Medium'),
(98, 'What is Blue-Green deployment, and when would you use it?', 'Blue-Green deployment alternates between two production environments for easy rollbacks and minimal downtime during updates.', 'Medium'),
(99, 'Explain the role of a configuration management tool like Ansible.', 'Configuration management tools automate provisioning and management of software and infrastructure, ensuring consistency and efficiency.', 'Medium'),
(100, 'Describe the benefits of using a cloud platform like AWS, Azure, or Google Cloud.', 'Cloud platforms offer scalability, cost-efficiency, global reach, and managed services, reducing operational burdens with security and compliance features.', 'Medium'),
(101, 'Explain the concept of \'closure\' in JavaScript.', 'A closure is a function that remembers its outer variables and can access them.', 'Hard'),
(102, 'Describe the use of Docker in a DevOps environment.', 'Docker allows for packaging applications in containers, facilitating consistent deployment across different environments.', 'Medium'),
(103, 'What is a \'race condition\' in software development?', 'A race condition occurs when the system\'s behavior depends on the sequence or timing of other uncontrollable events.', 'Medium'),
(104, 'How would you optimize a website\'s load time?', 'Optimizations can include minimizing HTTP requests, using CDNs, compressing files, caching, etc.', 'Hard'),
(105, 'What is the difference between SQL and NoSQL databases?', 'SQL databases are structured, use SQL, and are better for complex queries. NoSQL databases are flexible, scale well, and are good for hierarchical data storage.', 'Medium'),
(106, 'Can you explain the concept of \'state\' in React?', 'State in React is an object that holds some information that may change over the lifecycle of the component.', 'Medium'),
(107, 'What is continuous integration in DevOps?', 'Continuous integration is the practice of automating the integration of code changes into a software project.', 'Medium'),
(108, 'How do you implement a binary search algorithm?', 'Binary search involves repeatedly dividing in half the portion of the list that could contain the item, until you\'ve narrowed the possibilities to just one.', 'Medium'),
(109, 'Describe the MVC architecture.', 'MVC architecture stands for Model-View-Controller, separating the application into three interconnected components.', 'Medium'),
(110, 'What are microservices and how do they differ from monolithic architectures?', 'Microservices are a software development techniquea variant of the service-oriented architecture architectural style that structures an application as a collection of loosely coupled services. In a monolithic architecture, all components are interconnected and interdependent.', 'Medium'),
(111, 'Explain the difference between \'==\' and \'===\' in JavaScript.', '\'==\' compares values after type conversion, while \'===\' compares both value and type.', 'Hard'),
(112, 'What is Kubernetes and how does it relate to containerization?', 'Kubernetes is an open-source platform for automating deployment, scaling, and operations of application containers across clusters of hosts.', 'Medium'),
(113, 'Describe how you would implement a RESTful API in a back-end application.', 'A RESTful API is implemented by setting up HTTP routes (GET, POST, PUT, DELETE) and handling requests and responses in a stateless manner, often using JSON.', 'Medium'),
(114, 'What are the benefits of server-side rendering vs client-side rendering?', 'Server-side rendering improves initial page load time and SEO, while client-side rendering is good for dynamic websites with less initial loading content.', 'Medium'),
(115, 'How do NoSQL databases handle data scaling compared to traditional SQL databases?', 'NoSQL databases are generally more scalable and provide superior performance for large-scale applications due to their flexibility in handling unstructured data.', 'Medium'),
(116, 'Explain the use of hooks in React.', 'Hooks are functions that let you \'hook into\' React state and lifecycle features from function components.', 'Medium'),
(117, 'What is Infrastructure as Code (IaC) and its significance in DevOps?', 'IaC is the management of infrastructure (networks, virtual machines, load balancers, etc.) in a descriptive model, using code, which increases development and deployment speed.', 'Medium'),
(118, 'Describe the process of memoization in programming.', 'Memoization is an optimization technique used to speed up programs by storing the results of expensive function calls.', 'Hard'),
(119, 'What are the advantages of using a microservices architecture?', 'Advantages include easier scalability, flexibility in choosing technology, better fault isolation, and improved continuous deployment.', 'Easy'),
(120, 'Explain the SOLID principles in software engineering.', 'SOLID stands for Single Responsibility, Open-Closed, Liskov Substitution, Interface Segregation, and Dependency Inversion principles, guiding towards more maintainable, understandable, and flexible software.', 'Hard'),
(121, 'What is lazy loading in web development?', 'Lazy loading is a design pattern that delays loading of non-critical resources at page load time, reducing initial load time and page weight.', 'Medium'),
(122, 'Discuss the role of a load balancer in a distributed system.', 'A load balancer distributes network or application traffic across multiple servers to enhance responsiveness and availability of applications.', 'Medium'),
(123, 'How does indexing improve database query performance?', 'Indexing speeds up data retrieval operations by effectively creating a smaller, faster version of the database table.', 'Medium'),
(124, 'Explain event delegation in JavaScript.', 'Event delegation refers to the practice of using a single event listener to manage all events of a specific type for child elements.', 'Medium'),
(125, 'Explain the concept of \'closure\' in JavaScript.', 'A closure is a function that remembers its outer variables and can access them.', 'Hard'),
(126, 'Describe the use of Docker in a DevOps environment.', 'Docker allows for packaging applications in containers, facilitating consistent deployment across different environments.', 'Medium'),
(127, 'What is a \'race condition\' in software development?', 'A race condition occurs when the system\'s behavior depends on the sequence or timing of other uncontrollable events.', 'Hard'),
(128, 'How would you optimize a website\'s load time?', 'Optimizations can include minimizing HTTP requests, using CDNs, compressing files, caching, etc.', 'Medium'),
(129, 'What is the difference between SQL and NoSQL databases?', 'SQL databases are structured, use SQL, and are better for complex queries. NoSQL databases are flexible, scale well, and are good for hierarchical data storage.', 'Medium'),
(130, 'Can you explain the concept of \'state\' in React?', 'State in React is an object that holds some information that may change over the lifecycle of the component.', 'Medium'),
(131, 'What is continuous integration in DevOps?', 'Continuous integration is the practice of automating the integration of code changes into a software project.', 'Medium'),
(132, 'How do you implement a binary search algorithm?', 'Binary search involves repeatedly dividing in half the portion of the list that could contain the item, until you\'ve narrowed the possibilities to just one.', 'Medium'),
(133, 'Describe the MVC architecture.', 'MVC architecture stands for Model-View-Controller, separating the application into three interconnected components.', 'Medium'),
(134, 'What are microservices and how do they differ from monolithic architectures?', 'Microservices are a software development techniquea variant of the service-oriented architecture architectural style that structures an application as a collection of loosely coupled services. In a monolithic architecture, all components are interconnected and interdependent.', 'Hard'),
(135, 'Explain the difference between \'==\' and \'===\' in JavaScript.', '\'==\' compares values after type conversion, while \'===\' compares both value and type.', 'Easy'),
(136, 'What is Kubernetes and how does it relate to containerization?', 'Kubernetes is an open-source platform for automating deployment, scaling, and operations of application containers across clusters of hosts.', 'Hard'),
(137, 'Describe how you would implement a RESTful API in a back-end application.', 'A RESTful API is implemented by setting up HTTP routes (GET, POST, PUT, DELETE) and handling requests and responses in a stateless manner, often using JSON.', 'Medium'),
(138, 'What are the benefits of server-side rendering vs client-side rendering?', 'Server-side rendering improves initial page load time and SEO, while client-side rendering is good for dynamic websites with less initial loading content.', 'Medium'),
(139, 'How do NoSQL databases handle data scaling compared to traditional SQL databases?', 'NoSQL databases are generally more scalable and provide superior performance for large-scale applications due to their flexibility in handling unstructured data.', 'Medium'),
(140, 'Explain the use of hooks in React.', 'Hooks are functions that let you \'hook into\' React state and lifecycle features from function components.', 'Medium'),
(141, 'What is Infrastructure as Code (IaC) and its significance in DevOps?', 'IaC is the management of infrastructure (networks, virtual machines, load balancers, etc.) in a descriptive model, using code, which increases development and deployment speed.', 'Hard'),
(142, 'Describe the process of memoization in programming.', 'Memoization is an optimization technique used to speed up programs by storing the results of expensive function calls.', 'Medium'),
(143, 'What are the advantages of using a microservices architecture?', 'Advantages include easier scalability, flexibility in choosing technology, better fault isolation, and improved continuous deployment.', 'Medium'),
(144, 'Explain the SOLID principles in software engineering.', 'SOLID stands for Single Responsibility, Open-Closed, Liskov Substitution, Interface Segregation, and Dependency Inversion principles, guiding towards more maintainable, understandable, and flexible software.', 'Hard'),
(145, 'What is lazy loading in web development?', 'Lazy loading is a design pattern that delays loading of non-critical resources at page load time, reducing initial load time and page weight.', 'Medium'),
(146, 'Discuss the role of a load balancer in a distributed system.', 'A load balancer distributes network or application traffic across multiple servers to enhance responsiveness and availability of applications.', 'Medium'),
(147, 'How does indexing improve database query performance?', 'Indexing speeds up data retrieval operations by effectively creating a smaller, faster version of the database table.', 'Medium'),
(148, 'Explain event delegation in JavaScript.', 'Event delegation refers to the practice of using a single event listener to manage all events of a specific type for child elements.', 'Medium'),
(149, 'Explain the concept of \'closure\' in JavaScript.', 'A closure is a function that remembers its outer variables and can access them.', 'Medium'),
(150, 'Describe the use of Docker in a DevOps environment.', 'Docker allows for packaging applications in containers, facilitating consistent deployment across different environments.', 'Medium'),
(151, 'Design a distributed key-value store.', 'Focus on data partitioning, replication for fault tolerance, consistency models, and handling node failures.', 'Hard'),
(152, 'Implement a function to check if a binary tree is balanced.', 'Use a recursive function to check the height of each subtree; return false if the difference is more than one.', 'Hard'),
(153, 'Design a URL shortening service like bit.ly.', 'Consider efficient hashing, collision resolution, database schema, scalability, and API rate limiting.', 'Hard'),
(154, 'Design a recommendation system for a large e-commerce platform.', 'Use collaborative filtering, content-based filtering, or hybrid methods; consider scalability and real-time processing.', 'Hard'),
(155, 'Write an algorithm to find the median of a stream of numbers.', 'Use two heaps (max heap for lower half, min heap for upper half) to maintain the median.', 'Hard'),
(156, 'Explain the Raft consensus algorithm.', 'Discuss leader election, log replication, safety, and how Raft achieves consensus in a distributed system.', 'Hard'),
(157, 'Optimize a global, high-traffic content delivery network.', 'Use strategies like caching, edge locations, load balancing, and optimizing routing and data compression.', 'Hard'),
(158, 'Design a chat application that can scale to millions of users.', 'Consider websocket protocol for real-time communication, efficient message broadcasting, and scalable backend architecture.', 'Hard'),
(159, 'Implement a garbage collector for a programming language.', 'Understand memory management concepts like mark-and-sweep, reference counting, and generational collection.', 'Hard'),
(160, 'Design a scalable notification system for a social network.', 'Focus on system architecture, push vs. pull models, handling peak loads, database optimization, and message queuing.', 'Hard'),
(161, 'Explain the workings of the TCP protocol for a low-latency network.', 'Focus on the three-way handshake, congestion control (like TCP Fast Open, and CUBIC), and optimizing for reduced latency.', 'Hard'),
(162, 'Design and implement a concurrent hash map.', 'Implement with fine-grained locking or lock-free techniques to ensure thread safety and high concurrency.', 'Hard'),
(163, 'Find the Kth largest element in a stream of numbers.', 'Utilize a min-heap to keep track of the K largest elements, ensuring efficient insertion and extraction.', 'Hard'),
(164, 'Implement Google\'s PageRank algorithm.', 'Use graph-based algorithms focusing on eigenvector calculation and iterative approaches.', 'Hard'),
(165, 'Design an API rate limiter for a web service.', 'Use token bucket or leaky bucket algorithms, consider distributed storage for scalability.', 'Hard'),
(166, 'Optimize database queries for a high-traffic website.', 'Focus on indexing, query optimization, using caching, database sharding, and efficient schema design.', 'Hard'),
(167, 'Create a secure and scalable authentication system for a web application.', 'Implement OAuth for third-party integrations, use JWT for stateless authentication, and ensure protection against common security vulnerabilities.', 'Hard'),
(168, 'Design a system for efficient storage and retrieval of large-scale time-series data.', 'Optimize for write-heavy loads, use time-based partitioning, efficient indexing, and consider data compression techniques.', 'Hard'),
(169, 'Explain how a blockchain works and how to implement one.', 'Focus on cryptographic hashing, decentralized consensus algorithms (like Proof of Work), and the maintenance of a distributed ledger.', 'Hard'),
(170, 'Design an efficient parking lot management system.', 'Use object-oriented design principles, focus on efficiently handling different vehicle sizes, and optimizing space usage.', 'Hard'),
(171, 'Develop a machine learning model to predict stock prices.', 'Consider time series analysis, regression models, and reinforcement learning; pay attention to features and data preprocessing.', 'Hard'),
(172, 'Write a custom memory allocator for a C++ application.', 'Discuss memory pool allocation, handling fragmentation, and optimizing for allocation/deallocation speed.', 'Hard'),
(173, 'Design a real-time multiplayer online game architecture.', 'Focus on handling high network traffic, efficient state synchronization, latency reduction, and scalability.', 'Hard'),
(174, 'Implement a distributed file system.', 'Address challenges in data distribution, replication, fault tolerance, consistency, and performance.', 'Hard'),
(175, 'Optimize a search algorithm for a large dataset in a distributed environment.', 'Implement distributed searching algorithms like MapReduce for scalability and efficiency.', 'Hard'),
(176, 'Design a data pipeline for processing big data in real-time.', 'Utilize stream processing frameworks (like Apache Kafka, Spark Streaming), ensure fault tolerance, and manage backpressure.', 'Hard'),
(177, 'Build a high-frequency trading system and discuss its components.', 'Focus on low latency, high throughput, reliable data feeds, order execution systems, and concurrent algorithms.', 'Hard'),
(178, 'Develop a deep learning model to analyze and interpret medical images.', 'Use convolutional neural networks, pay attention to dataset quality and preprocessing, and handle class imbalances.', 'Hard'),
(179, 'Create an AI that can play a complex board game at a competitive level.', 'Implement advanced AI techniques like Monte Carlo Tree Search, deep learning, and reinforcement learning.', 'Hard'),
(180, 'Design a fraud detection system for online transactions.', 'Use machine learning for anomaly detection, implement rule-based systems for known fraud patterns, ensure real-time processing.', 'Hard'),
(181, 'Implement a distributed graph processing framework.', 'Discuss vertex-centric computation, message passing between nodes, and optimizations for large-scale processing.', 'Hard'),
(182, 'Design a global video streaming service like Netflix.', 'Focus on CDN usage, adaptive bitrate streaming, content caching strategies, and handling peak traffic loads.', 'Hard'),
(183, 'Create a system to efficiently match job seekers with job postings.', 'Use NLP for parsing resumes, implement ranking algorithms, and optimize for search and matching efficiency.', 'Hard'),
(184, 'Design and implement a large-scale distributed cache system.', 'Consider consistency, data partitioning, eviction policies, and fault tolerance in distributed caching.', 'Hard'),
(185, 'Optimize network protocols for a satellite communication system.', 'Address latency, data loss, and bandwidth issues; optimize for long-distance and high-latency networks.', 'Hard'),
(186, 'Develop an autonomous vehicle\'s path planning algorithm.', 'Implement algorithms considering real-time obstacle avoidance, dynamic path adjustments, and efficient routing.', 'Hard'),
(187, 'Design a scalable and reliable messaging system for a large corporation.', 'Utilize message queues (like Kafka, RabbitMQ), ensure fault tolerance, and implement load balancing.', 'Hard'),
(188, 'Implement a natural language processing algorithm to understand and answer user queries.', 'Use NLP techniques like tokenization, parsing, and deep learning models for understanding and generating responses.', 'Hard'),
(189, 'Create an efficient algorithm for real-time anomaly detection in network traffic.', 'Implement statistical models or machine learning algorithms to detect unusual patterns indicative of anomalies.', 'Hard'),
(190, 'Design a system to manage and process Internet of Things (IoT) data.', 'Focus on handling large-scale data influx, real-time processing, data storage, and analytics.', 'Hard'),
(191, 'Build a compiler for a new programming language.', 'Discuss lexical analysis, parsing, syntax tree generation, semantic analysis, and code generation.', 'Hard'),
(192, 'Implement a robust text editor with features like auto-complete and syntax highlighting.', 'Consider efficient data structures for text storage (like gap buffers), and algorithms for syntax parsing.', 'Hard'),
(193, 'Design a scalable infrastructure for an online advertising platform.', 'Focus on handling high-volume traffic, data analytics, ad targeting algorithms, and ensuring low-latency responses.', 'Hard'),
(194, 'Develop a machine learning algorithm to detect fake news on social media.', 'Use NLP for text analysis, implement classification algorithms, and consider the challenge of unstructured data.', 'Hard'),
(195, 'Optimize an SQL database for a high-volume financial transaction system.', 'Focus on transaction isolation levels, indexing strategies, query optimization, and database sharding.', 'Hard'),
(196, 'Design a cloud-based virtual desktop infrastructure.', 'Address virtualization technologies, resource allocation, security, and remote access protocols.', 'Hard'),
(197, 'Create a real-time sports analytics system using sensor data.', 'Utilize streaming data processing, machine learning for pattern recognition, and efficient data storage solutions.', 'Hard'),
(198, 'Implement a quantum algorithm for solving a well-known computational problem.', 'Discuss quantum computing principles, qubit manipulation, and specific algorithms like Grover\'s or Shor\'s algorithm.', 'Hard'),
(199, 'Design a secure mobile payment system for developing countries.', 'Focus on security protocols, offline capabilities, user authentication, and low-resource optimizations.', 'Hard'),
(200, 'Build a scalable image processing pipeline for a photo-sharing app.', 'Implement distributed processing, efficient storage, and consider ML techniques for feature extraction.', 'Hard');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `interview_title` varchar(255) NOT NULL,
  `feedback_text` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `interviews`
--

CREATE TABLE `interviews` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `interview_type` varchar(100) NOT NULL,
  `score` int(11) DEFAULT 0,
  `feedback` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interviews`
--

INSERT INTO `interviews` (`id`, `user_id`, `interview_type`, `score`, `feedback`, `created_at`) VALUES
(1, 1, 'Technical Interview', 46, 'Strong technical skills, needs more clarity.', '2025-10-22 01:15:03'),
(2, 1, 'HR Interview', 38, 'Good communication and confidence.', '2025-11-12 15:27:03'),
(4, 2, 'Technical Interview', 45, 'Strong technical skills, good problem solving.', '2025-11-10 04:00:00'),
(5, 2, 'HR Interview', 38, 'Good communication, needs more confidence.', '2025-11-12 08:45:00'),
(6, 2, 'Managerial Interview', 42, 'Good leadership skills, can improve clarity.', '2025-11-14 11:15:00'),
(7, 2, 'Technical Interview', 45, 'Strong technical skills, good problem solving.', '2025-11-10 04:00:00'),
(8, 2, 'HR Interview', 38, 'Good communication, needs more confidence.', '2025-11-12 08:45:00'),
(9, 2, 'Managerial Interview', 42, 'Good leadership skills, can improve clarity.', '2025-11-14 11:15:00'),
(10, 1, 'Technical Interview', 46, 'Strong technical skills, needs more clarity.', '2025-10-22 01:15:03'),
(11, 1, 'HR Interview', 38, 'Good communication and confidence.', '2025-11-12 15:27:03'),
(12, 1, 'Managerial Interview', 42, 'Good leadership skills, can improve clarity.', '2025-11-14 11:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `interview_answers`
--

CREATE TABLE `interview_answers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `answer` text NOT NULL,
  `answered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `interview_results`
--

CREATE TABLE `interview_results` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `interview_title` varchar(255) NOT NULL,
  `score` int(11) NOT NULL,
  `feedback` text DEFAULT NULL,
  `interview_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `interview_results`
--

INSERT INTO `interview_results` (`id`, `user_id`, `interview_title`, `score`, `feedback`, `interview_date`) VALUES
(1, 1, 'AI Basics Interview', 85, 'Good understanding of concepts.', '2025-11-10 14:00:00'),
(2, 1, 'Technical Interview', 92, 'Excellent problem solving and coding skills.', '2025-10-22 06:45:03'),
(3, 1, 'HR Interview', 78, 'Good communication, but can improve confidence.', '2025-11-12 20:57:03'),
(4, 1, 'Managerial Interview', 85, 'Strong leadership skills, articulate ideas well.', '2025-11-14 16:45:00'),
(5, 1, 'AI Technical Round', 96, 'Outstanding technical knowledge and quick thinking.', '2025-11-15 11:00:00'),
(6, 1, 'Final HR Round', 88, 'Confident, clear communication, very professional.', '2025-11-16 10:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `reference_answers`
--

CREATE TABLE `reference_answers` (
  `id` int(11) NOT NULL,
  `question` text DEFAULT NULL,
  `answer` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `resumes`
--

CREATE TABLE `resumes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resumes`
--

INSERT INTO `resumes` (`id`, `user_id`, `user_name`, `email`, `file_path`, `uploaded_at`) VALUES
(1, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760255843_Monika_Resumee.docx', '2025-10-12 07:57:23'),
(2, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760255853_Monika_Resumee.docx', '2025-10-12 07:57:33'),
(3, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760256082_Monika_Resumee.docx', '2025-10-12 08:01:22'),
(4, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760256301_Monika_Resumee.docx', '2025-10-12 08:05:01'),
(5, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760258404_Monika_Resumee.docx', '2025-10-12 08:40:04'),
(6, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760259000_Monika_Resumee.docx', '2025-10-12 08:50:00'),
(7, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760259396_Monika Resume.docx', '2025-10-12 08:56:36'),
(8, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760259802_Monika_Resumee.docx', '2025-10-12 09:03:22'),
(9, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760259873_Monika_Resumee.docx', '2025-10-12 09:04:33'),
(10, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760260028_Monika_Resumee.docx', '2025-10-12 09:07:08'),
(11, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760260200_Monika_Resumee.docx', '2025-10-12 09:10:00'),
(12, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760260242_Monika_Resumee.docx', '2025-10-12 09:10:42'),
(13, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760260292_Monika_Resumee.docx', '2025-10-12 09:11:32'),
(14, 3, 'Mithra', 'mithra@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760260442_Monika_Resumee.docx', '2025-10-12 09:14:02'),
(15, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760262776_Monika Resume.docx', '2025-10-12 09:52:56'),
(16, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760266150_Monika Resume.docx', '2025-10-12 10:49:10'),
(17, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760269868_Monika_Resumee.docx', '2025-10-12 11:51:08'),
(18, 2, 'Keerthika', 'keerthika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760287318_Monika Resume.docx', '2025-10-12 16:41:58'),
(19, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760325470_Monika_Resumee.docx', '2025-10-13 03:17:50'),
(20, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760326052_Monika_Resumee.docx', '2025-10-13 03:27:32'),
(21, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760340871_Monika_Resumee.docx', '2025-10-13 07:34:31'),
(22, 5, 'kaviya', 'kavya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760345649_Monika_Resumee.docx', '2025-10-13 08:54:09'),
(23, 2, 'Keerthika', 'keerthika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760351028_Monika_Resumee.docx', '2025-10-13 10:23:48'),
(24, 2, 'Keerthika', 'keerthika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760351567_Monika_Resumee.docx', '2025-10-13 10:32:47'),
(25, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760516353_Monika_Resumee.docx', '2025-10-15 08:19:13'),
(26, 6, 'Sabaris', 'sabaris@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760517226_Priya Resume.pdf', '2025-10-15 08:33:46'),
(27, 6, 'Sabaris', 'sabaris@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760517832_SUBASRI K-RESUME.pdf', '2025-10-15 08:43:52'),
(28, 6, 'Sabaris', 'sabaris@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760538404_Priya Resume.pdf', '2025-10-15 14:26:44'),
(29, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760542117_Monika_Resumee.docx', '2025-10-15 15:28:37'),
(30, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760585327_Priya Resume.pdf', '2025-10-16 03:28:47'),
(31, 7, 'Prakalya', 'prakalya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760589435_Priya Resume.pdf', '2025-10-16 04:37:15'),
(32, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1760604744_Monika Resume.docx', '2025-10-16 08:52:24'),
(33, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761284198_Priya Resume.pdf', '2025-10-24 05:36:38'),
(34, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761284669_Monika Resume.docx', '2025-10-24 05:44:29'),
(35, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761284866_Priya Resume.pdf', '2025-10-24 05:47:46'),
(36, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761284956_Monika Resume.docx', '2025-10-24 05:49:16'),
(37, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761284998_Monika Resume.docx', '2025-10-24 05:49:58'),
(38, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761285237_Monika Resume.docx', '2025-10-24 05:53:57'),
(39, 4, 'Priya', 'priya@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1761286678_Priya Resume.pdf', '2025-10-24 06:17:58'),
(40, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1762148990_Resume_Monika.docx', '2025-11-03 05:49:50'),
(41, 12, 'test', 'test@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1762849620_Priya Resume.pdf', '2025-11-11 08:27:00'),
(42, 12, 'test', 'test@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1762849877_Mithra_Resume.pdf', '2025-11-11 08:31:17'),
(43, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1762955404_Priya Resume.pdf', '2025-11-12 13:50:04'),
(44, 13, 'Mithra_23', 'mithrav05@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763005987_Resume_Monika.docx', '2025-11-13 03:53:07'),
(45, 14, 'Mohana', 'mona@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763007801_Mithra_Resume.pdf', '2025-11-13 04:23:21'),
(46, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763013643_Mithra_Resume.pdf', '2025-11-13 06:00:43'),
(47, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763016253_Mithra_Resume.pdf', '2025-11-13 06:44:13'),
(48, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763016604_Mithra_Resume.pdf', '2025-11-13 06:50:04'),
(49, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763103787_Monika_Resumee.docx', '2025-11-14 07:03:07'),
(50, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763303638_Mithra_Resume.pdf', '2025-11-16 14:33:58'),
(51, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763303791_Mithra_Resume.pdf', '2025-11-16 14:36:31'),
(52, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763303805_Mithra_Resume.pdf', '2025-11-16 14:36:45'),
(53, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763303866_Mithra_Resume.pdf', '2025-11-16 14:37:46'),
(54, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763303892_Mithra_Resume.pdf', '2025-11-16 14:38:12'),
(55, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763304076_Mithra_Resume.pdf', '2025-11-16 14:41:16'),
(56, 15, 'Monika', 'moni@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763304319_Monika Resume.docx', '2025-11-16 14:45:19'),
(57, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763372504_Mithra_Resume.pdf', '2025-11-17 09:41:44'),
(58, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763372524_Mithra_Resume.pdf', '2025-11-17 09:42:04'),
(59, 16, 'kavitha', 'kavitha@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763610120_Mithra_Resume.pdf', '2025-11-20 03:42:00'),
(60, 13, 'Mithra_23', 'mithrav05@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763704111_Paper EDA Final.pdf', '2025-11-21 05:48:31'),
(61, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1763991744_Monika Resume.docx', '2025-11-24 13:42:24'),
(62, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764309438_Mithra_Resume.pdf', '2025-11-28 05:57:18'),
(63, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764309844_Mithra_Resume.pdf', '2025-11-28 06:04:04'),
(64, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764310240_Mithra_Resume.pdf', '2025-11-28 06:10:40'),
(65, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764310763_Mithra_Resume.pdf', '2025-11-28 06:19:23'),
(66, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764311330_Mithra_Resume.pdf', '2025-11-28 06:28:50'),
(67, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764311471_Monika Resume.docx', '2025-11-28 06:31:11'),
(68, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764312573_Monika Resume.docx', '2025-11-28 06:49:33'),
(69, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764905124_Monika Resume.docx', '2025-12-05 03:25:24'),
(70, 1, 'Monika', 'monika@gmail.com', 'C:\\xampp\\htdocs\\mock_interview/uploads/1764907155_Mithra_Resume.pdf', '2025-12-05 03:59:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `photo`, `password`, `created_at`) VALUES
(1, 'Monika', 'monika@gmail.com', NULL, '$2y$10$OR5tnATCcGRtwmiXC.YJhOvvq9UKehqlKtS8JK3R0hPtBZJMTRTpS', '2025-10-11 06:55:52'),
(2, 'Keerthika', 'keerthika@gmail.com', NULL, '$2y$10$WNOExIION9XIo2SXxCcbduTljn/zWG3tLnZj7LjwJhF933u4LDZFy', '2025-10-12 07:38:39'),
(3, 'Mithra', 'mithra@gmail.com', NULL, '$2y$10$1OjK2S5BRVUCOJyhHwnAw.ZwyqrZRzcT38XXIk7L3.nm2DmYhoJ2e', '2025-10-12 07:51:22'),
(4, 'Priya', 'priya@gmail.com', NULL, '$2y$10$Qm5hr78YhZDh8wmVxCRc0OAqEKYQLV1IiL5jlPxKQfr.BE8f4NG46', '2025-10-13 03:25:44'),
(5, 'kaviya', 'kavya@gmail.com', NULL, '$2y$10$IrilByTAyzK./WiVsQ6S0OrSMo0eeO/gfzcEPtEkrLKAnLNostwYK', '2025-10-13 08:53:29'),
(6, 'Sabaris', 'sabaris@gmail.com', NULL, '$2y$10$jS0ZuqN/e/s1bVGLABSGN.CDETKbyVmRbs4D.ZKiitFuqELYqt6CK', '2025-10-15 08:32:44'),
(7, 'Prakalya', 'prakalya@gmail.com', NULL, '$2y$10$bQCn5gcZsyL/pfHrgVPgve1WsGdxT.ZA.SDtFneJooejR55KNnCLO', '2025-10-16 04:36:50'),
(10, 'Ramya', 'ramya@gmail.com', NULL, '$2y$10$m0BKqv/HUj4kM99YtI4HguiPg16KkKT7JvD9jeTPCj.DWrI7vo3iu', '2025-11-03 04:49:06'),
(12, 'test', 'test@gmail.com', NULL, '$2y$10$Bzndxc1V486mGcmedWLffuZFJNcQ.g1Yr3ZsaPcEhi.8qqKdnI.UC', '2025-11-11 08:25:51'),
(13, 'Mithra_23', 'mithrav05@gmail.com', NULL, '$2y$10$xMkj1ZGRZqy7Gei/pRX1rehyTkMyNN6o9LB4.BSeQQ81rbSlfHXf.', '2025-11-13 03:51:53'),
(14, 'Mohana', 'mona@gmail.com', NULL, '$2y$10$NQYijEq/d3XfnuML/9Ms6OuN3J/1NUWkdj5HrP5OEPFfDlyNlOkp.', '2025-11-13 04:22:24'),
(15, 'Monika', 'moni@gmail.com', NULL, '$2y$10$rz4XB0xbu7kwn6yAj2XgPeC/POY4tcu7/tyq0B1vwAubkmK/cNQ/u', '2025-11-16 14:18:09'),
(16, 'kavitha', 'kavitha@gmail.com', NULL, '$2y$10$7DGUtJN11JyEcC0nE2B1S.yyG3A1.hz1cNtxV36tAafZ1lsOhAPDm', '2025-11-20 03:40:42'),
(17, 'Lavs', 'abc@gmail.com', NULL, '$2y$10$sEr9nEcOfi5Dg7ekIiO9Euv29dyUDAjCzzQ10AI9AmXmtNyB0l0da', '2025-11-28 05:51:55'),
(18, 'hhgdttdv', 'lavs@gaail.com', NULL, '$2y$10$.D/ugXDzADSH45Iw3vhPzeu9POLOKlvPkDh0Sck1GWv0wSckfkEBi', '2025-11-28 05:53:02');

-- --------------------------------------------------------

--
-- Table structure for table `user_answers`
--

CREATE TABLE `user_answers` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `score` int(11) DEFAULT 0,
  `tech_score` int(11) DEFAULT 0,
  `comm_score` int(11) DEFAULT 0,
  `grammar_score` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_answers`
--

INSERT INTO `user_answers` (`id`, `user_id`, `question`, `answer`, `created_at`, `score`, `tech_score`, `comm_score`, `grammar_score`) VALUES
(1, 1, 'Optimize a global, high-traffic content delivery network.', 'top to Mysore Global High traffic content delivery network', '2025-10-12 11:16:47', 0, 0, 0, 0),
(2, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'in the TCP protocol for a low latency networks the working principle is to make efficient', '2025-10-12 11:16:47', 0, 0, 0, 0),
(3, 1, 'Create an AI that can play a complex board game at a competitive level.', 'to create an Ei that can play a complex boat game at a competitive level it make an efficient', '2025-10-12 11:16:47', 0, 0, 0, 0),
(4, 1, 'Optimize network protocols for a satellite communication system.', 'and efficiency', '2025-10-12 11:16:47', 0, 0, 0, 0),
(6, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'connection establishment data transfer with reliability', '2025-10-12 11:55:24', 0, 0, 0, 0),
(7, 1, 'Create an AI that can play a complex board game at a competitive level.', 'creating and AI that can play a complex board game at a competitive level involve multiple steps for creating and AI Complex board game', '2025-10-12 11:55:24', 0, 0, 0, 0),
(8, 1, 'Optimize network protocols for a satellite communication system.', 'to optimise the protocol for a satellite communication system to transfer the information from one place to the another', '2025-10-12 11:55:24', 0, 0, 0, 0),
(9, 2, 'Optimize a global, high-traffic content delivery network.', 'you Ch catching and CDA notes to serve content a closed to uses', '2025-10-12 16:47:15', 0, 0, 0, 0),
(10, 2, 'Explain the workings of the TCP protocol for a low-latency network.', 'TCP established as a reliable connection before data transfer using s y n and acknowledgement in low latency network this handset is very fast due to minimal propagation delay', '2025-10-12 16:47:15', 0, 0, 0, 0),
(11, 2, 'Create an AI that can play a complex board game at a competitive level.', 'creating and AI that can play a complex boat game at a competitive level involves multiple steps for understanding the game mechanic to implementing advanced algorithms', '2025-10-12 16:47:15', 0, 0, 0, 0),
(12, 2, 'Optimize network protocols for a satellite communication system.', 'top to my son network protocol for a satellite communication', '2025-10-12 16:47:15', 0, 0, 0, 0),
(13, 1, 'Optimize a global, high-traffic content delivery network.', 'Global High traffic content delivery network', '2025-10-13 03:20:10', 0, 0, 0, 0),
(14, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'the working principle of the TCP protocol for a low latency network is to communicate with each other', '2025-10-13 03:20:10', 0, 0, 0, 0),
(15, 1, 'Create an AI that can play a complex board game at a competitive level.', 'to create an AI that can play a complex board game at the competitive level for student purpose', '2025-10-13 03:20:10', 0, 0, 0, 0),
(16, 1, 'Optimize network protocols for a satellite communication system.', 'to optimise the network protocol for a satellite communication system is to managely each other and transform the data from one place to another', '2025-10-13 03:20:10', 0, 0, 0, 0),
(17, 1, 'Optimize a global, high-traffic content delivery network.', 'and global high traffic content delivery network occupies and information it stores in a day', '2025-10-13 07:37:07', 0, 0, 0, 0),
(18, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'the working principle of the DCP protocol for a low latency network is to communicate with each other', '2025-10-13 07:37:07', 0, 0, 0, 0),
(19, 1, 'Create an AI that can play a complex board game at a competitive level.', 'to create an yeah that can play a complex more game at the competitive level for scalability and reusability', '2025-10-13 07:37:07', 0, 0, 0, 0),
(20, 1, 'Optimize network protocols for a satellite communication system.', 'protocol for a satellite communication system to transfer the information', '2025-10-13 07:37:07', 0, 0, 0, 0),
(21, 5, 'Optimize a global, high-traffic content delivery network.', 'by the traffic jam', '2025-10-13 08:59:42', 0, 0, 0, 0),
(22, 5, 'Explain the workings of the TCP protocol for a low-latency network.', 'transmission', '2025-10-13 08:59:42', 0, 0, 0, 0),
(23, 5, 'Create an AI that can play a complex board game at a competitive level.', 'Complex boating that a competition level of a managing the complexity between the two days', '2025-10-13 08:59:42', 0, 0, 0, 0),
(24, 5, 'Optimize network protocols for a satellite communication system.', 'network protocol for satellite communication system to transfer the information from one place to another with the data security', '2025-10-13 08:59:42', 0, 0, 0, 0),
(25, 6, 'What is the difference between compilation and interpretation?', 'compilation is used in C programming it check the entire program but the interpretation interpretation is the line by line and it is used in the Python programming', '2025-10-15 08:37:40', 0, 0, 0, 0),
(26, 6, 'Explain the concept of polymorphism.', 'in Java Polimer vision is define character many faces under the two types of polymers compact in polynomials and rented Formalism', '2025-10-15 08:37:40', 0, 0, 0, 0),
(27, 6, 'Define encapsulation and give an example.', 'data and methods', '2025-10-15 08:37:40', 0, 0, 0, 0),
(28, 6, 'What is an abstract class, and how is it different from an interface?', 'for acting the abstract class we cannot the use to create an object in the interface it is used instead of multiple inheritance by inheriting the one interface to another interface using the implement keyword', '2025-10-15 08:37:40', 0, 0, 0, 0),
(29, 6, 'Describe the principles of Object-Oriented Programming (OOP).', 'means that is no need to create at no need to call the each classes no we are using the object by using that object we can found the n number of methods and functions so object oriented programming is most useful other', '2025-10-15 08:37:40', 0, 0, 0, 0),
(30, 7, 'What is the difference between compilation and interpretation?', 'compilation is the process which is used in a Java and interpreneur is the another process which is used in the JAVA in the compilation it calculate and debate the entire code and the interpretation in excel erring line by line', '2025-10-16 04:40:17', 0, 0, 0, 0),
(31, 7, 'Explain the concept of polymorphism.', 'programming it can classified as a compile time polymorphism and run time polymorphism in the compile time polymorphism it can be class of a method overloading and method', '2025-10-16 04:40:17', 0, 0, 0, 0),
(32, 7, 'Define encapsulation and give an example.', 'encapsulation is', '2025-10-16 04:40:17', 0, 0, 0, 0),
(33, 7, 'What is an abstract class, and how is it different from an interface?', 'abstract class is the method which is used to define the class abstract', '2025-10-16 04:40:17', 0, 0, 0, 0),
(34, 7, 'Describe the principles of Object-Oriented Programming (OOP).', 'programming as class objects inheritance incapsulation abstraction', '2025-10-16 04:40:17', 0, 0, 0, 0),
(35, 1, 'Optimize a global, high-traffic content delivery network.', 'high traffic content delivery network but the help of a network topologies', '2025-10-16 09:00:14', 0, 2, 0, 8),
(36, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'network is to appeara awaking principal with enable consequences', '2025-10-16 09:00:14', 0, 2, 0, 8),
(37, 1, 'Create an AI that can play a complex board game at a competitive level.', 'Shukriya Tanya then can play a complete body at a competitive level for better convenience and better performance', '2025-10-16 09:00:14', 0, 0, 0, 8),
(38, 1, 'Optimize network protocols for a satellite communication system.', 'the network protocols which is used for a satellite communication system for passing the information from one place to another', '2025-10-16 09:00:14', 0, 2, 0, 8),
(39, 4, 'Tell me about yourself.', 'hi I am Monika I am currently position in M Kumaraswamy College of Engineering in the domain of Information Technology I am billing to do a programming languages in Java Python Nancy', '2025-10-24 06:20:04', 0, 6, 0, 6),
(40, 4, 'Explain about your project.', 'I complete in the project and database management system in the title of eCommerce platform', '2025-10-24 06:20:04', 0, 2, 0, 6),
(41, 4, 'Explain the concept of polymorphism.', 'compilation is the nearest interpreter which is used for check the code in a line value manner', '2025-10-24 06:20:04', 0, 0, 0, 8),
(42, 4, 'Define encapsulation and give an example.', 'encapsulation is the process of mapping unnecessary details', '2025-10-24 06:20:04', 0, 2, 0, 8),
(43, 4, 'Describe the principles of Object-Oriented Programming (OOP).', 'which is used to high the Anna security details and show only the essential details for the user when the class of describe the substance in me this', '2025-10-24 06:20:04', 0, 2, 0, 8),
(44, 12, 'Tell me about yourself.', 'information technology of Engineering', '2025-11-11 08:29:37', 0, 0, 0, 8),
(45, 12, 'Explain about your project.', 'quantity trading analysis and medical with Quantum', '2025-11-11 08:29:37', 0, 0, 0, 8),
(46, 12, 'What is the difference between compilation and interpretation?', 'quantity trading analysis and medical with Quantum ready', '2025-11-11 08:29:37', 0, 0, 0, 8),
(47, 12, 'Explain the concept of polymorphism.', 'Samsung is the multiple Samsung', '2025-11-11 08:29:37', 0, 0, 0, 8),
(48, 12, 'What is an abstract class, and how is it different from an interface?', 'models from', '2025-11-11 08:29:37', 0, 0, 0, 8),
(49, 12, 'Describe the principles of Object-Oriented Programming (OOP).', 'models from other', '2025-11-11 08:29:37', 0, 0, 0, 8),
(50, 1, 'Tell me about yourself.', 'degree in information technology at M Kumaraswamy College of Engineering and passionate about rent in developers so I said certificates many certifications in the course at and the eima now I am professionally add me the curricular skills and extra professional skills with the better result to start my career in web developer', '2025-11-12 13:54:34', 0, 2, 2, 6),
(51, 1, 'Explain about your project.', 'Database Management connectivity and the database management connectivity perform the major role in the eCommerce platform it in was both the login and login page catalogue page up to the payment page I complete that so the project will bills better decision about him', '2025-11-12 13:54:34', 0, 2, 0, 6),
(52, 1, 'What is the difference between compilation and interpretation?', 'compilation is the method which compiles the entire code with step by step manner interpretation is a method which is used to interpret entire the code', '2025-11-12 13:54:34', 0, 0, 0, 8),
(53, 1, 'Explain the concept of polymorphism.', 'polymorphism polymorphism is the method which is used in OOPS concepts it shows it when one object performs multiple operations it consist of two mother method overloading and method overriding', '2025-11-12 13:54:34', 0, 0, 0, 8),
(54, 1, 'Define encapsulation and give an example.', 'encapsulation is the method which is used to wrapping the unnecessary details and so one thing only the essential details', '2025-11-12 13:54:34', 0, 2, 0, 8),
(55, 1, 'What is an abstract class, and how is it different from an interface?', 'abstract classes a method when normal classes declared with the keyword of abstract it shows the Hamster class and abstraction is nothing but it hiding the unnecessary details and so only the essential detail for the user understanding', '2025-11-12 13:54:34', 0, 2, 0, 8),
(56, 1, 'Describe the principles of Object-Oriented Programming (OOP).', 'the principles of object oriented programming is nothing but it consists of 7 classes classes objects inheritance in capsules abstractions and polymorphism', '2025-11-12 13:54:34', 0, 0, 0, 8),
(57, 13, 'Tell me about yourself.', 'I am Monika I am correctly pursuing my Bachelor degree in M Kumaraswamy College of Engineering I am a passionate about a friend developer and begin my career with the perfect printing developer in reputed or organisation', '2025-11-13 04:04:18', 0, 0, 0, 6),
(58, 13, 'Explain about your project.', 'during my academic side done my projects in the domain of a database management system and title of eCommerce platform which include the login login page to cottage include the payment page at done by project in the help of a Bacon', '2025-11-13 04:04:18', 0, 4, 0, 8),
(59, 13, 'What is the Document Object Model (DOM)?', 'document object model is mostly used in the JavaScript Enterprises and it ensure the how the back and under how would manage the efficiency', '2025-11-13 04:04:18', 0, 2, 0, 8),
(60, 13, 'Explain the difference between HTTP and HTTPS.', 'hypertext transfer protocol does not have a secure sense and the hypertext transfer protocol security will the man if the schedule when the data is transferred from one place to another it should handles in the data should be a secure after reaching the particular end of a', '2025-11-13 04:04:18', 0, 0, 0, 8),
(61, 13, 'What is CORS (Cross-Origin Resource Sharing)?', 'information from one place to another', '2025-11-13 04:04:18', 0, 0, 0, 8),
(62, 13, 'Describe the purpose of a web server like Apache or Nginx.', 'one of the life of web server the work of work server is to communicate the information from the webclined and the client show the information through the browser', '2025-11-13 04:04:18', 0, 0, 0, 8),
(63, 14, 'Discuss the advantages and disadvantages of different sorting algorithms.', 'much', '2025-11-13 04:33:18', 0, 0, 0, 8),
(64, 15, 'Tell me about yourself.', 'good morning to all I am Monika I am currently question my Bachelors Degree in M Kumaraswamy College of Engineering at the Domino\'s Information Technology I am a passionate of rent and developer and I\'m start my girl your with the self objective who long', '2025-11-16 14:49:39', 0, 0, 0, 6),
(65, 15, 'Tell me about yourself.', 'I Monica I am currently question my Bachelors Degree in M Kumaraswamy College of Engineering in the domain of Information Technology', '2025-11-16 14:58:21', 0, 2, 0, 6),
(66, 15, 'Explain about your project.', 'I done a project in eCommerce platform with the back and personality with features of login and payment status', '2025-11-16 14:58:21', 0, 0, 0, 6),
(67, 15, 'Optimize a global, high-traffic content delivery network.', 'to optimise the high class Global High traffic content delivery network to form network communication between a two operations', '2025-11-16 14:58:21', 0, 2, 0, 8),
(68, 15, 'Explain the workings of the TCP protocol for a low-latency network.', 'the working principle of the TCP protocol for a low latency network is to reduce the functionality between two components', '2025-11-16 14:58:21', 0, 2, 0, 8),
(69, 15, 'Create an AI that can play a complex board game at a competitive level.', 'to Kriya hi that can play a complex boat game at a competitive level so we can need to expose the functionality between the two features', '2025-11-16 14:58:21', 0, 0, 0, 8),
(70, 15, 'Optimize network protocols for a satellite communication system.', 'to optimise the network protocol for a satellite communication system is to enhance the protocols and why we need to show the particular protocols basically the satellites communication is nothing but to communicate the information from one place to the another', '2025-11-16 14:58:21', 0, 2, 0, 8),
(71, 15, 'Tell me about yourself.', 'I am Monika I am currently Persian my Bachelors Degree in information technology at M Kumaraswamy College of Engineering I am a passionate about a front and development with MNC companies', '2025-11-16 15:05:08', 0, 0, 0, 6),
(72, 15, 'Explain about your project.', 'I done a project in e-commerce platforms which completely works upon with the bank and development and I use the two less exam control panel which helps to save the highest 12 varies in the PHP my admin', '2025-11-16 15:05:08', 0, 0, 0, 6),
(73, 15, 'Optimize a global, high-traffic content delivery network.', 'to optimise the Global High traffic content delivery network it should demonstrate the entire project activities and it optimise how to network will be travelled from one place to the another', '2025-11-16 15:05:08', 0, 2, 0, 8),
(74, 15, 'Explain the workings of the TCP protocol for a low-latency network.', 'the explaining the working process of the TCP protocol for a low atoms in network is nothing but to ensure how they transmission control protocol work and how the process control and error control and how it dynamically responsi objectives to store the network activities', '2025-11-16 15:05:08', 0, 4, 0, 8),
(75, 15, 'Create an AI that can play a complex board game at a competitive level.', 'to create a new that can play a complex boat game at a competitive level to demonstrate how the board game will choose that that complexity of the technology will incompass the artificial intelligence', '2025-11-16 15:05:08', 0, 0, 0, 8),
(76, 15, 'Optimize network protocols for a satellite communication system.', 'to create a new that can play a complex boat game at a competitive level to demonstrate how the board game will choose that that complexity of the technology will incompass the artificial intelligence', '2025-11-16 15:05:08', 0, 0, 0, 8),
(77, 15, 'Tell me about yourself.', 'I am Monica and currently pursing me bachelor degree in information technology at M Kumaraswamy College of Engineering', '2025-11-16 15:17:19', 0, 0, 0, 6),
(78, 15, 'Explain about your project.', 'I done a project in e-commerce platform with a will tryined back and personality as exam control panel', '2025-11-16 15:17:19', 0, 0, 0, 6),
(79, 15, 'Optimize a global, high-traffic content delivery network.', 'to optimise a Global High traffic content delivery network it shows the functionality and change the information between the two places', '2025-11-16 15:17:19', 0, 2, 0, 8),
(80, 15, 'Explain the workings of the TCP protocol for a low-latency network.', 'the working procedure of the transmission control protocol for a low latency network it shows how the flow control and error control of the functionality works and how it Express the dimensionality', '2025-11-16 15:17:19', 0, 2, 0, 8),
(81, 15, 'Create an AI that can play a complex board game at a competitive level.', 'by using a methodologies be a easily clear the complex boat game at a competitive level', '2025-11-16 15:17:19', 0, 0, 0, 8),
(82, 15, 'Optimize network protocols for a satellite communication system.', 'to optimise high traffic content delivery network and how we can increase the network protocols for a satellite communication it basic any use that purpose of to transfer the information from one place to another', '2025-11-16 15:17:19', 0, 2, 0, 8),
(83, 16, 'Tell me about yourself.', 'Information Technology name Kumaraswamy College of Engineering. I am passionate about Software engineer and was well versed in a Java, Python And SC language.', '2025-11-20 03:48:11', 0, 4, 0, 8),
(84, 16, 'Explain about your project.', 'My project is about AI virtual market.', '2025-11-20 03:48:11', 0, 2, 0, 10),
(85, 16, 'What is the difference between an array and a linked list?', 'Linked list two types, singly list and doubly linked list.', '2025-11-20 03:48:11', 0, 0, 0, 10),
(86, 16, 'Explain the time complexity of an algorithm.', 'Complexity.', '2025-11-20 03:48:11', 0, 0, 0, 10),
(87, 16, 'Describe the difference between a binary search tree and a hash table.', 'Binary search which is used to handle the searching algorithm data structure problems. Hash table which is useful in the hashtags which is useful to describe the hash languages.', '2025-11-20 03:48:11', 0, 2, 0, 10),
(88, 16, 'What is a linked list and how does it work?', 'Linked list is a type of data which can be used to derive both the single enclosed and West.', '2025-11-20 03:48:11', 0, 0, 0, 10),
(89, 16, 'Explain the concept of recursion.', 'datas which can be derived and can be described as a language', '2025-11-20 03:48:11', 0, 0, 0, 8),
(90, 16, 'Discuss the advantages and disadvantages of different sorting algorithms.', 'Sorting algorithms is used to help the data structure algorithms. The latest advantage and disadvantage of the sorting algorithms helps you find the languages of the models.', '2025-11-20 03:48:11', 0, 2, 0, 10),
(91, 1, 'Tell me about yourself.', 'Hi Monica I\'m currently purchasing my bachelor\'s degree in information technology of engineering I\'m a passionate about a friend in developer and I\'m start my career with a friend with the passionated friend in development and I\'m completed some certifications related to the course so I decided to choose that the print and developer as a goal for us', '2025-11-24 13:47:54', 0, 0, 2, 6),
(92, 1, 'Explain about your project.', 'I', '2025-11-24 13:47:54', 0, 0, 0, 6),
(93, 1, 'Optimize a global, high-traffic content delivery network.', 'To optimize a global high traffic content delivery Network', '2025-11-24 13:47:54', 0, 2, 0, 8),
(94, 1, 'Explain the workings of the TCP protocol for a low-latency network.', 'The working of the TCP protocol for a low latency Networkers to communicate with each other', '2025-11-24 13:47:54', 0, 2, 0, 8),
(95, 1, 'Create an AI that can play a complex board game at a competitive level.', 'The working of the TCP protocol for a low latency networkers to communicate with each other', '2025-11-24 13:47:54', 0, 2, 0, 8),
(96, 1, 'Optimize network protocols for a satellite communication system.', 'To optimize', '2025-11-24 13:47:54', 0, 0, 0, 8),
(97, 1, 'Discuss the advantages and disadvantages of different sorting algorithms.', 'My next', '2025-12-05 04:00:02', 0, 0, 0, 8);

-- --------------------------------------------------------

--
-- Table structure for table `user_communication`
--

CREATE TABLE `user_communication` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `tone` varchar(50) DEFAULT 'Not evaluated',
  `pitch` varchar(50) DEFAULT 'Not evaluated',
  `clarity` varchar(50) DEFAULT 'Not evaluated',
  `grammar` varchar(50) DEFAULT 'Not evaluated',
  `pronunciation` varchar(50) DEFAULT 'Not evaluated',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_feedback`
--

CREATE TABLE `user_feedback` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `technical` varchar(50) NOT NULL,
  `communication` varchar(50) NOT NULL,
  `overall` varchar(50) NOT NULL,
  `website_design` varchar(50) NOT NULL,
  `ease_of_use` varchar(50) NOT NULL,
  `ai_accuracy` varchar(50) NOT NULL,
  `ai_support` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_feedback`
--

INSERT INTO `user_feedback` (`id`, `user_id`, `technical`, `communication`, `overall`, `website_design`, `ease_of_use`, `ai_accuracy`, `ai_support`, `created_at`) VALUES
(1, 6, 'Good', 'Good', 'Good', 'Excellent', 'Good', 'Excellent', 'Excellent', '2025-10-15 14:52:55'),
(2, 6, 'Good', 'Good', 'Good', 'Excellent', 'Good', 'Excellent', 'Excellent', '2025-10-15 14:55:24'),
(3, 6, 'Good', 'Good', 'Good', 'Excellent', 'Good', 'Excellent', 'Excellent', '2025-10-15 15:19:17'),
(4, 7, 'Average', 'Good', 'Good', 'Good', 'Good', 'Excellent', 'Good', '2025-10-16 04:40:59'),
(5, 1, 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', '2025-11-12 14:41:50'),
(6, 13, 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', '2025-11-13 04:05:33'),
(7, 14, 'Average', 'Good', 'Excellent', 'Good', 'Good', 'Good', 'Average', '2025-11-13 04:34:13'),
(8, 16, 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', '2025-11-20 03:49:08'),
(9, 1, 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', 'Good', '2025-11-24 13:49:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_answers`
--
ALTER TABLE `ai_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `interviews`
--
ALTER TABLE `interviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `interview_answers`
--
ALTER TABLE `interview_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `interview_results`
--
ALTER TABLE `interview_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reference_answers`
--
ALTER TABLE `reference_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `resumes`
--
ALTER TABLE `resumes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_answers`
--
ALTER TABLE `user_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_communication`
--
ALTER TABLE `user_communication`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_answers`
--
ALTER TABLE `ai_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=201;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `interviews`
--
ALTER TABLE `interviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `interview_answers`
--
ALTER TABLE `interview_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `interview_results`
--
ALTER TABLE `interview_results`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reference_answers`
--
ALTER TABLE `reference_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `resumes`
--
ALTER TABLE `resumes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `user_answers`
--
ALTER TABLE `user_answers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `user_communication`
--
ALTER TABLE `user_communication`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_feedback`
--
ALTER TABLE `user_feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `interviews`
--
ALTER TABLE `interviews`
  ADD CONSTRAINT `interviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `interview_answers`
--
ALTER TABLE `interview_answers`
  ADD CONSTRAINT `interview_answers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `resumes`
--
ALTER TABLE `resumes`
  ADD CONSTRAINT `resumes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_communication`
--
ALTER TABLE `user_communication`
  ADD CONSTRAINT `user_communication_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD CONSTRAINT `user_feedback_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
