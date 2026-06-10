--
-- Database: `ecommerce_verify`
--

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL auto_increment,
  `customer_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `delivery_id` int(11) default NULL,
  `status` enum('Order Placed','Approved','Rejected','Delivery Assigned','Out for Delivery','Delivered','Return Requested','Returned','Return Accepted','Return Rejected','Delivery Rejected') default 'Order Placed',
  `packing_video` varchar(255) default NULL,
  `delivery_video` varchar(255) default NULL,
  `seller_reject_reason` varchar(255) default NULL,
  `delivery_reject_reason` varchar(255) default NULL,
  `created_at` timestamp NOT NULL default CURRENT_TIMESTAMP,
  `return_video` varchar(255) default NULL,
  `return_reject_reason` text,
  `return_status` varchar(50) default NULL,
  `return_requested_at` timestamp NULL default NULL,
  `return_verified_at` timestamp NULL default NULL,
  PRIMARY KEY  (`id`),
  KEY `customer_id` (`customer_id`),
  KEY `seller_id` (`seller_id`),
  KEY `delivery_id` (`delivery_id`),
  KEY `idx_return_status` (`status`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=17 ;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `seller_id`, `delivery_id`, `status`, `packing_video`, `delivery_video`, `seller_reject_reason`, `delivery_reject_reason`, `created_at`, `return_video`, `return_reject_reason`, `return_status`, `return_requested_at`, `return_verified_at`) VALUES
(1, 2, 1, 3, 'Return Rejected', 'packing_1.mp4', 'delivery_1.mp4', NULL, 'More products missing than matched', '2026-01-09 15:12:41', 'return_1.mp4', 'Mismatch in returned items', 'Rejected', NULL, NULL),
(2, 2, 1, NULL, 'Order Placed', 'packing_2.mp4', NULL, NULL, NULL, '2026-01-10 09:40:29', NULL, NULL, NULL, NULL, NULL),
(3, 2, 1, 3, 'Out for Delivery', 'packing_3.mp4', 'delivery_3.mp4', NULL, NULL, '2026-01-10 10:02:44', NULL, NULL, NULL, NULL, NULL),
(4, 2, 1, 3, 'Out for Delivery', 'packing_4.mp4', 'delivery_4.mp4', NULL, NULL, '2026-01-10 10:32:55', NULL, NULL, NULL, NULL, NULL),
(5, 2, 1, 3, 'Out for Delivery', 'packing_5.mp4', 'delivery_5.mp4', NULL, NULL, '2026-01-10 11:25:19', NULL, NULL, NULL, NULL, NULL),
(6, 2, 1, NULL, 'Order Placed', 'packing_6.mp4', NULL, NULL, NULL, '2026-01-10 14:37:57', NULL, NULL, NULL, NULL, NULL),
(7, 2, 1, NULL, 'Order Placed', 'packing_7.mp4', NULL, NULL, NULL, '2026-01-10 14:46:40', NULL, NULL, NULL, NULL, NULL),
(8, 2, 1, NULL, 'Order Placed', 'packing_8.mp4', NULL, NULL, NULL, '2026-01-10 15:00:38', NULL, NULL, NULL, NULL, NULL),
(9, 2, 1, NULL, 'Order Placed', 'packing_9.mp4', NULL, NULL, NULL, '2026-01-10 15:11:17', NULL, NULL, NULL, NULL, NULL),
(10, 2, 1, 3, 'Delivery Assigned', 'packing_10.mp4', NULL, NULL, NULL, '2026-01-10 15:47:50', NULL, NULL, NULL, NULL, NULL),
(11, 2, 1, NULL, 'Order Placed', 'packing_11.mp4', NULL, NULL, NULL, '2026-01-10 15:49:04', NULL, NULL, NULL, NULL, NULL),
(12, 2, 1, 3, 'Delivery Assigned', 'packing_12.mp4', NULL, NULL, NULL, '2026-01-10 16:36:29', NULL, NULL, NULL, NULL, NULL),
(13, 2, 1, NULL, 'Order Placed', 'packing_13.mp4', NULL, NULL, NULL, '2026-01-10 16:46:19', NULL, NULL, NULL, NULL, NULL),
(14, 2, 1, 3, 'Rejected', 'packing_14.mp4', 'delivery_14.mp4', NULL, NULL, '2026-01-10 16:46:43', 'return_14.mp4', NULL, 'Rejected', NULL, NULL),
(15, 2, 1, NULL, 'Order Placed', NULL, NULL, NULL, NULL, '2026-01-10 19:42:21', NULL, NULL, NULL, NULL, NULL),
(16, 2, 1, 3, 'Return Rejected', 'packing_16.mp4', 'delivery_16.mp4', NULL, NULL, '2026-01-26 19:29:08', 'return_16.mp4', 'Mismatch in returned items', 'Rejected', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL auto_increment,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  PRIMARY KEY  (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=19 ;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`) VALUES
(3, 1, 1, 1),
(4, 2, 1, 1),
(5, 3, 1, 1),
(6, 4, 1, 1),
(7, 5, 1, 1),
(8, 6, 1, 1),
(9, 7, 1, 1),
(10, 8, 1, 1),
(11, 9, 1, 1),
(12, 10, 1, 1),
(13, 11, 1, 1),
(14, 12, 1, 1),
(15, 13, 1, 1),
(16, 14, 1, 1),
(17, 15, 2, 1),
(18, 16, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL auto_increment,
  `seller_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(255) default NULL,
  `specification` text,
  `price` decimal(10,2) default NULL,
  `stock` int(11) default '0',
  `created_at` timestamp NOT NULL default CURRENT_TIMESTAMP,
  PRIMARY KEY  (`id`),
  KEY `seller_id` (`seller_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=3 ;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `seller_id`, `name`, `image`, `specification`, `price`, `stock`, `created_at`) VALUES
(1, 1, 'Oppo A96', 'oppo.jpg', 'Qualcomn Snapdragon 712, Camera:50mp+2mp, 65w Fast Charge', '20000.00', 3, '2026-01-09 14:32:13'),
(2, 1, 'Macbook Pro', 'download.jpg', 'Apple Laptop', '150000.00', 19, '2026-01-10 19:24:37');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL auto_increment,
  `role` enum('admin','seller','customer','delivery','return') NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) default NULL,
  `mobile` varchar(15) default NULL,
  `address` varchar(255) default NULL,
  `shop_name` varchar(100) default NULL,
  `shop_address` varchar(255) default NULL,
  `age` int(11) default NULL,
  `gender` enum('male','female','other') default NULL,
  `licence_no` varchar(50) default NULL,
  `aadhar_no` varchar(20) default NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected') default 'pending',
  `created_at` timestamp NOT NULL default CURRENT_TIMESTAMP,
  PRIMARY KEY  (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role`, `name`, `email`, `mobile`, `address`, `shop_name`, `shop_address`, `age`, `gender`, `licence_no`, `aadhar_no`, `username`, `password`, `status`, `created_at`) VALUES
(1, 'seller', 'Raj', 'raj@gmail.com', '8124484080', NULL, 'shop', 'Trichy', NULL, NULL, NULL, NULL, 'raj', '1234', 'approved', '2026-01-09 14:29:45'),
(2, 'customer', 'Vijay', 'vijay@gmail.com', '8929090909', 'Trichy', NULL, NULL, NULL, NULL, NULL, NULL, 'akil', '1234', 'approved', '2026-01-09 14:32:47'),
(3, 'delivery', 'sam', 'sam@gmail.com', '8929090909', NULL, NULL, NULL, 24, 'male', '080375474672', '395750439930', 'sam', '1234', 'approved', '2026-01-09 14:39:26'),
(4, 'return', 'Vijay', 'vijay@gmail.com', '9876522345', 'djibvqe', NULL, NULL, NULL, NULL, NULL, NULL, 'vijay', '1234', 'approved', '2026-01-09 16:25:42');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`delivery_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;