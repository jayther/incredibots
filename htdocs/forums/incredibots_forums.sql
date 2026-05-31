-- MySQL dump 8.23
--
-- Host: localhost    Database: incredibots_forums
---------------------------------------------------------
-- Server version	3.23.58

--
-- Table structure for table `phpbb_auth_access`
--

CREATE TABLE `phpbb_auth_access` (
  `group_id` mediumint(8) NOT NULL default '0',
  `forum_id` smallint(5) unsigned NOT NULL default '0',
  `auth_view` tinyint(1) NOT NULL default '0',
  `auth_read` tinyint(1) NOT NULL default '0',
  `auth_post` tinyint(1) NOT NULL default '0',
  `auth_reply` tinyint(1) NOT NULL default '0',
  `auth_edit` tinyint(1) NOT NULL default '0',
  `auth_delete` tinyint(1) NOT NULL default '0',
  `auth_sticky` tinyint(1) NOT NULL default '0',
  `auth_announce` tinyint(1) NOT NULL default '0',
  `auth_vote` tinyint(1) NOT NULL default '0',
  `auth_pollcreate` tinyint(1) NOT NULL default '0',
  `auth_attachments` tinyint(1) NOT NULL default '0',
  `auth_mod` tinyint(1) NOT NULL default '0',
  KEY `group_id` (`group_id`),
  KEY `forum_id` (`forum_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_auth_access`
--



--
-- Table structure for table `phpbb_banlist`
--

CREATE TABLE `phpbb_banlist` (
  `ban_id` mediumint(8) unsigned NOT NULL auto_increment,
  `ban_userid` mediumint(8) NOT NULL default '0',
  `ban_ip` varchar(8) NOT NULL default '',
  `ban_email` varchar(255) default NULL,
  PRIMARY KEY  (`ban_id`),
  KEY `ban_ip_user_id` (`ban_ip`,`ban_userid`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_banlist`
--



--
-- Table structure for table `phpbb_categories`
--

CREATE TABLE `phpbb_categories` (
  `cat_id` mediumint(8) unsigned NOT NULL auto_increment,
  `cat_title` varchar(100) default NULL,
  `cat_order` mediumint(8) unsigned NOT NULL default '0',
  PRIMARY KEY  (`cat_id`),
  KEY `cat_order` (`cat_order`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_categories`
--


INSERT INTO `phpbb_categories` VALUES (1,'IncrediBots',10);
INSERT INTO `phpbb_categories` VALUES (2,'Off Topic',20);

--
-- Table structure for table `phpbb_config`
--

CREATE TABLE `phpbb_config` (
  `config_name` varchar(255) NOT NULL default '',
  `config_value` varchar(255) NOT NULL default '',
  PRIMARY KEY  (`config_name`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_config`
--


INSERT INTO `phpbb_config` VALUES ('config_id','1');
INSERT INTO `phpbb_config` VALUES ('board_disable','0');
INSERT INTO `phpbb_config` VALUES ('sitename','IncrediBots Forums');
INSERT INTO `phpbb_config` VALUES ('site_desc','');
INSERT INTO `phpbb_config` VALUES ('cookie_name','phpbb2mysql');
INSERT INTO `phpbb_config` VALUES ('cookie_path','/');
INSERT INTO `phpbb_config` VALUES ('cookie_domain','');
INSERT INTO `phpbb_config` VALUES ('cookie_secure','0');
INSERT INTO `phpbb_config` VALUES ('session_length','3600');
INSERT INTO `phpbb_config` VALUES ('allow_html','0');
INSERT INTO `phpbb_config` VALUES ('allow_html_tags','b,i,u,pre');
INSERT INTO `phpbb_config` VALUES ('allow_bbcode','1');
INSERT INTO `phpbb_config` VALUES ('allow_smilies','1');
INSERT INTO `phpbb_config` VALUES ('allow_sig','1');
INSERT INTO `phpbb_config` VALUES ('allow_namechange','0');
INSERT INTO `phpbb_config` VALUES ('allow_theme_create','0');
INSERT INTO `phpbb_config` VALUES ('allow_avatar_local','0');
INSERT INTO `phpbb_config` VALUES ('allow_avatar_remote','0');
INSERT INTO `phpbb_config` VALUES ('allow_avatar_upload','0');
INSERT INTO `phpbb_config` VALUES ('enable_confirm','1');
INSERT INTO `phpbb_config` VALUES ('allow_autologin','1');
INSERT INTO `phpbb_config` VALUES ('max_autologin_time','0');
INSERT INTO `phpbb_config` VALUES ('override_user_style','0');
INSERT INTO `phpbb_config` VALUES ('posts_per_page','15');
INSERT INTO `phpbb_config` VALUES ('topics_per_page','50');
INSERT INTO `phpbb_config` VALUES ('hot_threshold','25');
INSERT INTO `phpbb_config` VALUES ('max_poll_options','10');
INSERT INTO `phpbb_config` VALUES ('max_sig_chars','255');
INSERT INTO `phpbb_config` VALUES ('max_inbox_privmsgs','50');
INSERT INTO `phpbb_config` VALUES ('max_sentbox_privmsgs','25');
INSERT INTO `phpbb_config` VALUES ('max_savebox_privmsgs','50');
INSERT INTO `phpbb_config` VALUES ('board_email_sig','Thanks, The IncrediBots Team');
INSERT INTO `phpbb_config` VALUES ('board_email','support@grubbygames.com');
INSERT INTO `phpbb_config` VALUES ('smtp_delivery','0');
INSERT INTO `phpbb_config` VALUES ('smtp_host','');
INSERT INTO `phpbb_config` VALUES ('smtp_username','');
INSERT INTO `phpbb_config` VALUES ('smtp_password','');
INSERT INTO `phpbb_config` VALUES ('sendmail_fix','0');
INSERT INTO `phpbb_config` VALUES ('require_activation','1');
INSERT INTO `phpbb_config` VALUES ('flood_interval','15');
INSERT INTO `phpbb_config` VALUES ('search_flood_interval','15');
INSERT INTO `phpbb_config` VALUES ('search_min_chars','3');
INSERT INTO `phpbb_config` VALUES ('max_login_attempts','5');
INSERT INTO `phpbb_config` VALUES ('login_reset_time','30');
INSERT INTO `phpbb_config` VALUES ('board_email_form','0');
INSERT INTO `phpbb_config` VALUES ('avatar_filesize','6144');
INSERT INTO `phpbb_config` VALUES ('avatar_max_width','80');
INSERT INTO `phpbb_config` VALUES ('avatar_max_height','80');
INSERT INTO `phpbb_config` VALUES ('avatar_path','images/avatars');
INSERT INTO `phpbb_config` VALUES ('avatar_gallery_path','images/avatars/gallery');
INSERT INTO `phpbb_config` VALUES ('smilies_path','images/smiles');
INSERT INTO `phpbb_config` VALUES ('default_style','1');
INSERT INTO `phpbb_config` VALUES ('default_dateformat','D M d, Y g:i a');
INSERT INTO `phpbb_config` VALUES ('board_timezone','0');
INSERT INTO `phpbb_config` VALUES ('prune_enable','1');
INSERT INTO `phpbb_config` VALUES ('privmsg_disable','0');
INSERT INTO `phpbb_config` VALUES ('gzip_compress','0');
INSERT INTO `phpbb_config` VALUES ('coppa_fax','866-429-3098');
INSERT INTO `phpbb_config` VALUES ('coppa_mail','Please fax to 866-429-3098.');
INSERT INTO `phpbb_config` VALUES ('record_online_users','2');
INSERT INTO `phpbb_config` VALUES ('record_online_date','1216416545');
INSERT INTO `phpbb_config` VALUES ('server_name','incredibots.com');
INSERT INTO `phpbb_config` VALUES ('server_port','80');
INSERT INTO `phpbb_config` VALUES ('script_path','/forums/');
INSERT INTO `phpbb_config` VALUES ('version','.0.23');
INSERT INTO `phpbb_config` VALUES ('rand_seed','6b5be3cc3e5670d6ee4bcd424d376608');
INSERT INTO `phpbb_config` VALUES ('board_startdate','1216407089');
INSERT INTO `phpbb_config` VALUES ('default_lang','english');

--
-- Table structure for table `phpbb_confirm`
--

CREATE TABLE `phpbb_confirm` (
  `confirm_id` char(32) NOT NULL default '',
  `session_id` char(32) NOT NULL default '',
  `code` char(6) NOT NULL default '',
  PRIMARY KEY  (`session_id`,`confirm_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_confirm`
--



--
-- Table structure for table `phpbb_disallow`
--

CREATE TABLE `phpbb_disallow` (
  `disallow_id` mediumint(8) unsigned NOT NULL auto_increment,
  `disallow_username` varchar(25) NOT NULL default '',
  PRIMARY KEY  (`disallow_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_disallow`
--



--
-- Table structure for table `phpbb_forum_prune`
--

CREATE TABLE `phpbb_forum_prune` (
  `prune_id` mediumint(8) unsigned NOT NULL auto_increment,
  `forum_id` smallint(5) unsigned NOT NULL default '0',
  `prune_days` smallint(5) unsigned NOT NULL default '0',
  `prune_freq` smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (`prune_id`),
  KEY `forum_id` (`forum_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_forum_prune`
--



--
-- Table structure for table `phpbb_forums`
--

CREATE TABLE `phpbb_forums` (
  `forum_id` smallint(5) unsigned NOT NULL default '0',
  `cat_id` mediumint(8) unsigned NOT NULL default '0',
  `forum_name` varchar(150) default NULL,
  `forum_desc` text,
  `forum_status` tinyint(4) NOT NULL default '0',
  `forum_order` mediumint(8) unsigned NOT NULL default '1',
  `forum_posts` mediumint(8) unsigned NOT NULL default '0',
  `forum_topics` mediumint(8) unsigned NOT NULL default '0',
  `forum_last_post_id` mediumint(8) unsigned NOT NULL default '0',
  `prune_next` int(11) default NULL,
  `prune_enable` tinyint(1) NOT NULL default '0',
  `auth_view` tinyint(2) NOT NULL default '0',
  `auth_read` tinyint(2) NOT NULL default '0',
  `auth_post` tinyint(2) NOT NULL default '0',
  `auth_reply` tinyint(2) NOT NULL default '0',
  `auth_edit` tinyint(2) NOT NULL default '0',
  `auth_delete` tinyint(2) NOT NULL default '0',
  `auth_sticky` tinyint(2) NOT NULL default '0',
  `auth_announce` tinyint(2) NOT NULL default '0',
  `auth_vote` tinyint(2) NOT NULL default '0',
  `auth_pollcreate` tinyint(2) NOT NULL default '0',
  `auth_attachments` tinyint(2) NOT NULL default '0',
  PRIMARY KEY  (`forum_id`),
  KEY `forums_order` (`forum_order`),
  KEY `cat_id` (`cat_id`),
  KEY `forum_last_post_id` (`forum_last_post_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_forums`
--


INSERT INTO `phpbb_forums` VALUES (1,1,'Game Discussion','Discuss <b>IncrediBots</b>, here.  Comment on the game, suggest new features, whatever you like!',0,20,7,2,8,NULL,0,0,0,1,1,1,1,3,3,1,1,3);
INSERT INTO `phpbb_forums` VALUES (2,1,'Replays and High Scores','Discuss <b>IncrediBots</b> replays and high scores!  \r\n\r\n<br><br>(You cannot make new topics in this forum, you can only reply to them.  To create a topic for a new replay, click the \"Comment on this replay\" button from within the game itself!)',0,30,0,0,0,NULL,0,0,0,3,1,1,1,3,3,1,3,0);
INSERT INTO `phpbb_forums` VALUES (3,2,'Off Topic','Chat about anything you like, even if it\'s not <b>IncrediBots</b>! Please, no spam, or other inappropriate content.',0,10,0,0,0,NULL,0,0,0,1,1,1,1,3,3,1,1,0);
INSERT INTO `phpbb_forums` VALUES (4,1,'Development Log','Find out what we\'ve added to <b>IncrediBots</b>, and what we plan to add in the future.',0,10,0,0,0,NULL,0,0,0,3,3,3,3,3,3,1,3,0);

--
-- Table structure for table `phpbb_groups`
--

CREATE TABLE `phpbb_groups` (
  `group_id` mediumint(8) NOT NULL auto_increment,
  `group_type` tinyint(4) NOT NULL default '1',
  `group_name` varchar(40) NOT NULL default '',
  `group_description` varchar(255) NOT NULL default '',
  `group_moderator` mediumint(8) NOT NULL default '0',
  `group_single_user` tinyint(1) NOT NULL default '1',
  PRIMARY KEY  (`group_id`),
  KEY `group_single_user` (`group_single_user`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_groups`
--


INSERT INTO `phpbb_groups` VALUES (1,1,'Anonymous','Personal User',0,1);
INSERT INTO `phpbb_groups` VALUES (2,1,'Admin','Personal User',0,1);
INSERT INTO `phpbb_groups` VALUES (3,1,'','Personal User',0,1);
INSERT INTO `phpbb_groups` VALUES (5,1,'','Personal User',0,1);
INSERT INTO `phpbb_groups` VALUES (6,1,'','Personal User',0,1);

--
-- Table structure for table `phpbb_posts`
--

CREATE TABLE `phpbb_posts` (
  `post_id` mediumint(8) unsigned NOT NULL auto_increment,
  `topic_id` mediumint(8) unsigned NOT NULL default '0',
  `forum_id` smallint(5) unsigned NOT NULL default '0',
  `poster_id` mediumint(8) NOT NULL default '0',
  `post_time` int(11) NOT NULL default '0',
  `poster_ip` varchar(8) NOT NULL default '',
  `post_username` varchar(25) default NULL,
  `enable_bbcode` tinyint(1) NOT NULL default '1',
  `enable_html` tinyint(1) NOT NULL default '0',
  `enable_smilies` tinyint(1) NOT NULL default '1',
  `enable_sig` tinyint(1) NOT NULL default '1',
  `post_edit_time` int(11) default NULL,
  `post_edit_count` smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (`post_id`),
  KEY `forum_id` (`forum_id`),
  KEY `topic_id` (`topic_id`),
  KEY `poster_id` (`poster_id`),
  KEY `post_time` (`post_time`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_posts`
--


INSERT INTO `phpbb_posts` VALUES (2,2,1,4,1219060031,'3a6d46d8','',1,0,1,0,NULL,0);
INSERT INTO `phpbb_posts` VALUES (3,2,1,5,1219090458,'405b6e1a','',1,0,0,0,1219103878,1);
INSERT INTO `phpbb_posts` VALUES (4,2,1,2,1219098600,'9a05bc26','',1,0,1,0,NULL,0);
INSERT INTO `phpbb_posts` VALUES (5,2,1,5,1219103979,'405b6e1a','',1,0,0,0,NULL,0);
INSERT INTO `phpbb_posts` VALUES (6,3,1,5,1219106013,'405b6e1a','',1,0,0,0,NULL,0);
INSERT INTO `phpbb_posts` VALUES (7,3,1,4,1219133159,'3a6d46d8','',1,0,1,0,NULL,0);
INSERT INTO `phpbb_posts` VALUES (8,3,1,2,1219163999,'9a05bc26','',1,0,1,0,NULL,0);

--
-- Table structure for table `phpbb_posts_text`
--

CREATE TABLE `phpbb_posts_text` (
  `post_id` mediumint(8) unsigned NOT NULL default '0',
  `bbcode_uid` varchar(10) NOT NULL default '',
  `post_subject` varchar(60) default NULL,
  `post_text` text,
  PRIMARY KEY  (`post_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_posts_text`
--


INSERT INTO `phpbb_posts_text` VALUES (2,'94b9a4d750','Great start!','Hey, a while ago I tried this game and thought it was awesome.\r\nNow I came back and it\'s even better! New challenge mode and stuff.\r\nI love the premade robots btw.\r\n\r\nI recommend posting this on the Fun motion forums; [url]http://www.fun-motion.com/forums/forumdisplay.php?f=2[/url] (It\'s a side dedicated to physics based games, like this)\r\n\r\nKeep up the good work and WOO first post :P');
INSERT INTO `phpbb_posts_text` VALUES (3,'67929e48f4','','Yep, incredibots has gotten way better. :D we need some advertising so it can get more popular, there are like 4 robots right now XD.');
INSERT INTO `phpbb_posts_text` VALUES (4,'560e1f3b94','','Hi guys,\r\n\r\nThanks for your kind words!  We haven\'t even launched/announced the game yet, as we don\'t feel it\'s complete.  We hope to have the beta version finished within the next 2 or 3 weeks, and we\'ll start increasing the user base slowly at that point :)\r\n\r\nStay tuned!');
INSERT INTO `phpbb_posts_text` VALUES (5,'8ff41a41ca','','Ooh, maybe i should start thinking up some suggestions for the game then :D');
INSERT INTO `phpbb_posts_text` VALUES (6,'35aff4fbbe','Suggestions!','Hmm, i was messing around with Working Model 2D and i thought of something that might help, i was thinking you can make it no collide in relative to 2 or more objects so if you select the objects you can check \'No Collide Objects\' or something\r\n\r\nAnd i dont know if it\'s possible but maybe put in tools like a Spring or Rope tool :D\r\n\r\nOne more idea is to maybe put in a \'Mouse Control\' tool. like a crosshair for a cannon or something. these ideas have been developing since i started playing incredibots, so its mostly based off of trial and error\r\n\r\ni havent really played with Box2D so i dont know if this stuff is possible but it would be really awesome if you  guys would put some of the ideas in the game, its really cool to have some influence over something that might become really popular someday :D');
INSERT INTO `phpbb_posts_text` VALUES (7,'643a9f85fe','','I just noticed the old pre-made bots where gone, I havn\'t even attempted making one lol =(\r\nAnyway nice suggestions! \r\n\r\nBtw, is this your first game you\'ve made with the box2d engine?');
INSERT INTO `phpbb_posts_text` VALUES (8,'5ff4628d38','','Thanks for the suggestions!  Excellent stuff :)  I have already considered a spring tool... that would definitely be useful.  The rest of your suggestions are new ideas for me!  Thanks!\r\n\r\nAnd yes, this is the first game we have developed using Box2D.');

--
-- Table structure for table `phpbb_privmsgs`
--

CREATE TABLE `phpbb_privmsgs` (
  `privmsgs_id` mediumint(8) unsigned NOT NULL auto_increment,
  `privmsgs_type` tinyint(4) NOT NULL default '0',
  `privmsgs_subject` varchar(255) NOT NULL default '0',
  `privmsgs_from_userid` mediumint(8) NOT NULL default '0',
  `privmsgs_to_userid` mediumint(8) NOT NULL default '0',
  `privmsgs_date` int(11) NOT NULL default '0',
  `privmsgs_ip` varchar(8) NOT NULL default '',
  `privmsgs_enable_bbcode` tinyint(1) NOT NULL default '1',
  `privmsgs_enable_html` tinyint(1) NOT NULL default '0',
  `privmsgs_enable_smilies` tinyint(1) NOT NULL default '1',
  `privmsgs_attach_sig` tinyint(1) NOT NULL default '1',
  PRIMARY KEY  (`privmsgs_id`),
  KEY `privmsgs_from_userid` (`privmsgs_from_userid`),
  KEY `privmsgs_to_userid` (`privmsgs_to_userid`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_privmsgs`
--



--
-- Table structure for table `phpbb_privmsgs_text`
--

CREATE TABLE `phpbb_privmsgs_text` (
  `privmsgs_text_id` mediumint(8) unsigned NOT NULL default '0',
  `privmsgs_bbcode_uid` varchar(10) NOT NULL default '0',
  `privmsgs_text` text,
  PRIMARY KEY  (`privmsgs_text_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_privmsgs_text`
--



--
-- Table structure for table `phpbb_ranks`
--

CREATE TABLE `phpbb_ranks` (
  `rank_id` smallint(5) unsigned NOT NULL auto_increment,
  `rank_title` varchar(50) NOT NULL default '',
  `rank_min` mediumint(8) NOT NULL default '0',
  `rank_special` tinyint(1) default '0',
  `rank_image` varchar(255) default NULL,
  PRIMARY KEY  (`rank_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_ranks`
--


INSERT INTO `phpbb_ranks` VALUES (2,'IncrediBots Staff',-1,1,'');
INSERT INTO `phpbb_ranks` VALUES (3,'IncrediBaby',0,0,'');
INSERT INTO `phpbb_ranks` VALUES (4,'Bot Builder',10,0,'');
INSERT INTO `phpbb_ranks` VALUES (5,'Cyborg',20,0,'');
INSERT INTO `phpbb_ranks` VALUES (6,'Hot Bot',30,0,'');
INSERT INTO `phpbb_ranks` VALUES (7,'RoboRadical',50,0,'');
INSERT INTO `phpbb_ranks` VALUES (8,'AutomatonicBomb',100,0,'');
INSERT INTO `phpbb_ranks` VALUES (9,'IncrediHuman',200,0,'');
INSERT INTO `phpbb_ranks` VALUES (10,'IncrediCyborg',500,0,'');
INSERT INTO `phpbb_ranks` VALUES (11,'IncrediBot Champion',1000,0,'');

--
-- Table structure for table `phpbb_search_results`
--

CREATE TABLE `phpbb_search_results` (
  `search_id` int(11) unsigned NOT NULL default '0',
  `session_id` varchar(32) NOT NULL default '',
  `search_time` int(11) NOT NULL default '0',
  `search_array` mediumtext NOT NULL,
  PRIMARY KEY  (`search_id`),
  KEY `session_id` (`session_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_search_results`
--


INSERT INTO `phpbb_search_results` VALUES (1833055105,'9402885957cceba0a7054b309c365bbb',1217077494,'a:7:{s:14:\"search_results\";s:0:\"\";s:17:\"total_match_count\";i:0;s:12:\"split_search\";N;s:7:\"sort_by\";i:0;s:8:\"sort_dir\";s:4:\"DESC\";s:12:\"show_results\";s:6:\"topics\";s:12:\"return_chars\";i:200;}');

--
-- Table structure for table `phpbb_search_wordlist`
--

CREATE TABLE `phpbb_search_wordlist` (
  `word_text` varchar(50) binary NOT NULL default '',
  `word_id` mediumint(8) unsigned NOT NULL auto_increment,
  `word_common` tinyint(1) unsigned NOT NULL default '0',
  PRIMARY KEY  (`word_text`),
  KEY `word_id` (`word_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_search_wordlist`
--


INSERT INTO `phpbb_search_wordlist` VALUES ('games',23,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('game',22,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('phpbb',3,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('fun',21,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('forums',20,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('first',19,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('dedicated',18,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('challenge',17,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('came',16,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('based',15,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('back',14,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('awesome',13,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('great',24,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('hey',25,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('keep',26,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('love',27,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('mode',28,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('motion',29,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('physics',30,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('post',31,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('posting',32,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('premade',33,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('reccomend',34,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('robots',35,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('side',36,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('start',37,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('stuff',38,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('thought',39,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('tried',40,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('while',41,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('woo',42,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('work',43,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('yep',73,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('right',72,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('popular',71,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('incredibots',70,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('advertising',69,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('announced',49,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('base',50,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('beta',51,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('complete',52,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('feel',53,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('finished',54,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('guys',55,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('hope',56,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('increasing',57,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('kind',58,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('launched',59,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('next',60,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('point',61,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('slowly',62,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('stay',63,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('thanks',64,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('tuned',65,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('user',66,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('weeks',67,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('words',68,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('ooh',74,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('suggestions',75,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('thinking',76,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('2',77,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('become',78,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('box2d',79,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('cannon',80,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('check',81,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('collide',82,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('control',83,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('cool',84,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('crosshair',85,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('developing',86,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('error',87,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('help',88,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('hmm',89,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('i',90,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('idea',91,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('ideas',92,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('influence',93,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('make',94,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('messing',95,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('might',96,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('model',97,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('mostly',98,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('mouse',99,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('objects',100,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('one',101,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('played',102,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('playing',103,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('possible',104,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('relative',105,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('rope',106,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('select',107,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('since',108,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('someday',109,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('spring',110,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('started',111,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('tool',112,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('tools',113,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('trial',114,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('working',115,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('anyway',116,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('attempted',117,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('bots',118,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('engine',119,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('havnt',120,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('lol',121,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('made',122,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('making',123,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('nice',124,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('noticed',125,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('youve',126,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('using',142,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('useful',141,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('rest',140,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('excellent',139,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('developed',138,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('definitely',137,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('considered',136,0);
INSERT INTO `phpbb_search_wordlist` VALUES ('already',135,0);

--
-- Table structure for table `phpbb_search_wordmatch`
--

CREATE TABLE `phpbb_search_wordmatch` (
  `post_id` mediumint(8) unsigned NOT NULL default '0',
  `word_id` mediumint(8) unsigned NOT NULL default '0',
  `title_match` tinyint(1) NOT NULL default '0',
  KEY `post_id` (`post_id`),
  KEY `word_id` (`word_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_search_wordmatch`
--


INSERT INTO `phpbb_search_wordmatch` VALUES (2,26,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,25,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,13,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,14,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,15,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,16,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,17,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,18,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,19,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,20,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,21,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,23,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,27,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,28,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,29,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,30,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,31,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,32,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,33,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,34,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,35,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,36,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,38,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,39,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,40,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,41,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,42,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,43,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,24,1);
INSERT INTO `phpbb_search_wordmatch` VALUES (2,37,1);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,73,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,35,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,72,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,71,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,70,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (3,69,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,37,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,49,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,50,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,51,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,52,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,53,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,54,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,55,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,56,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,57,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,58,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,59,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,60,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,61,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,62,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,63,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,64,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,65,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,66,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,67,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (4,68,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (5,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (5,74,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (5,37,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (5,75,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (5,76,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,15,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,13,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,38,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,39,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,71,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,70,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,55,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,76,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,77,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,78,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,79,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,80,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,81,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,82,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,83,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,84,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,85,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,86,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,87,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,88,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,89,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,90,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,91,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,92,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,93,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,94,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,95,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,96,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,97,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,98,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,99,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,100,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,101,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,102,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,103,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,104,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,105,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,106,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,107,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,108,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,109,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,110,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,111,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,112,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,113,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,114,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,115,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (6,75,1);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,116,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,117,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,118,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,79,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,119,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,19,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,120,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,121,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,122,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,123,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,124,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,125,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,101,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,33,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,75,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (7,126,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,141,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,112,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,64,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,75,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,38,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,110,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,140,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,92,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,22,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,19,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,139,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,138,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,137,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,136,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,79,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,135,0);
INSERT INTO `phpbb_search_wordmatch` VALUES (8,142,0);

--
-- Table structure for table `phpbb_sessions`
--

CREATE TABLE `phpbb_sessions` (
  `session_id` char(32) NOT NULL default '',
  `session_user_id` mediumint(8) NOT NULL default '0',
  `session_start` int(11) NOT NULL default '0',
  `session_time` int(11) NOT NULL default '0',
  `session_ip` char(8) NOT NULL default '0',
  `session_page` int(11) NOT NULL default '0',
  `session_logged_in` tinyint(1) NOT NULL default '0',
  `session_admin` tinyint(2) NOT NULL default '0',
  PRIMARY KEY  (`session_id`),
  KEY `session_user_id` (`session_user_id`),
  KEY `session_id_ip_user_id` (`session_id`,`session_ip`,`session_user_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_sessions`
--


INSERT INTO `phpbb_sessions` VALUES ('ba5c4f72f07ecae09d202078d1a5b5ef',-1,1219793877,1219793877,'9a05bc26',0,0,0);
INSERT INTO `phpbb_sessions` VALUES ('c2a08e31cfca8d6e730dffcee8c49bfa',2,1219850285,1219850285,'9a05bc26',0,1,0);
INSERT INTO `phpbb_sessions` VALUES ('0b4e84f2b075177b7423b1d00eaa257f',3,1219793877,1219793877,'9a05bc26',0,1,0);

--
-- Table structure for table `phpbb_sessions_keys`
--

CREATE TABLE `phpbb_sessions_keys` (
  `key_id` varchar(32) NOT NULL default '0',
  `user_id` mediumint(8) NOT NULL default '0',
  `last_ip` varchar(8) NOT NULL default '0',
  `last_login` int(11) NOT NULL default '0',
  PRIMARY KEY  (`key_id`,`user_id`),
  KEY `last_login` (`last_login`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_sessions_keys`
--


INSERT INTO `phpbb_sessions_keys` VALUES ('3d08dfd87aee29afcac214653f1dd41a',2,'9a05bc26',1219850285);
INSERT INTO `phpbb_sessions_keys` VALUES ('346240b99276aa361de1ffda4b541f1e',4,'3a6d46d8',1219383249);
INSERT INTO `phpbb_sessions_keys` VALUES ('0c524d3eeed08fe6d06b8af2d48572fd',5,'405b6e1a',1219103852);

--
-- Table structure for table `phpbb_smilies`
--

CREATE TABLE `phpbb_smilies` (
  `smilies_id` smallint(5) unsigned NOT NULL auto_increment,
  `code` varchar(50) default NULL,
  `smile_url` varchar(100) default NULL,
  `emoticon` varchar(75) default NULL,
  PRIMARY KEY  (`smilies_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_smilies`
--


INSERT INTO `phpbb_smilies` VALUES (1,':D','icon_biggrin.gif','Very Happy');
INSERT INTO `phpbb_smilies` VALUES (2,':-D','icon_biggrin.gif','Very Happy');
INSERT INTO `phpbb_smilies` VALUES (3,':grin:','icon_biggrin.gif','Very Happy');
INSERT INTO `phpbb_smilies` VALUES (4,':)','icon_smile.gif','Smile');
INSERT INTO `phpbb_smilies` VALUES (5,':-)','icon_smile.gif','Smile');
INSERT INTO `phpbb_smilies` VALUES (6,':smile:','icon_smile.gif','Smile');
INSERT INTO `phpbb_smilies` VALUES (7,':(','icon_sad.gif','Sad');
INSERT INTO `phpbb_smilies` VALUES (8,':-(','icon_sad.gif','Sad');
INSERT INTO `phpbb_smilies` VALUES (9,':sad:','icon_sad.gif','Sad');
INSERT INTO `phpbb_smilies` VALUES (10,':o','icon_surprised.gif','Surprised');
INSERT INTO `phpbb_smilies` VALUES (11,':-o','icon_surprised.gif','Surprised');
INSERT INTO `phpbb_smilies` VALUES (12,':eek:','icon_surprised.gif','Surprised');
INSERT INTO `phpbb_smilies` VALUES (13,':shock:','icon_eek.gif','Shocked');
INSERT INTO `phpbb_smilies` VALUES (14,':?','icon_confused.gif','Confused');
INSERT INTO `phpbb_smilies` VALUES (15,':-?','icon_confused.gif','Confused');
INSERT INTO `phpbb_smilies` VALUES (16,':???:','icon_confused.gif','Confused');
INSERT INTO `phpbb_smilies` VALUES (17,'8)','icon_cool.gif','Cool');
INSERT INTO `phpbb_smilies` VALUES (18,'8-)','icon_cool.gif','Cool');
INSERT INTO `phpbb_smilies` VALUES (19,':cool:','icon_cool.gif','Cool');
INSERT INTO `phpbb_smilies` VALUES (20,':lol:','icon_lol.gif','Laughing');
INSERT INTO `phpbb_smilies` VALUES (21,':x','icon_mad.gif','Mad');
INSERT INTO `phpbb_smilies` VALUES (22,':-x','icon_mad.gif','Mad');
INSERT INTO `phpbb_smilies` VALUES (23,':mad:','icon_mad.gif','Mad');
INSERT INTO `phpbb_smilies` VALUES (24,':P','icon_razz.gif','Razz');
INSERT INTO `phpbb_smilies` VALUES (25,':-P','icon_razz.gif','Razz');
INSERT INTO `phpbb_smilies` VALUES (26,':razz:','icon_razz.gif','Razz');
INSERT INTO `phpbb_smilies` VALUES (27,':oops:','icon_redface.gif','Embarassed');
INSERT INTO `phpbb_smilies` VALUES (28,':cry:','icon_cry.gif','Crying or Very sad');
INSERT INTO `phpbb_smilies` VALUES (29,':evil:','icon_evil.gif','Evil or Very Mad');
INSERT INTO `phpbb_smilies` VALUES (30,':twisted:','icon_twisted.gif','Twisted Evil');
INSERT INTO `phpbb_smilies` VALUES (31,':roll:','icon_rolleyes.gif','Rolling Eyes');
INSERT INTO `phpbb_smilies` VALUES (32,':wink:','icon_wink.gif','Wink');
INSERT INTO `phpbb_smilies` VALUES (33,';)','icon_wink.gif','Wink');
INSERT INTO `phpbb_smilies` VALUES (34,';-)','icon_wink.gif','Wink');
INSERT INTO `phpbb_smilies` VALUES (35,':!:','icon_exclaim.gif','Exclamation');
INSERT INTO `phpbb_smilies` VALUES (36,':?:','icon_question.gif','Question');
INSERT INTO `phpbb_smilies` VALUES (37,':idea:','icon_idea.gif','Idea');
INSERT INTO `phpbb_smilies` VALUES (38,':arrow:','icon_arrow.gif','Arrow');
INSERT INTO `phpbb_smilies` VALUES (39,':|','icon_neutral.gif','Neutral');
INSERT INTO `phpbb_smilies` VALUES (40,':-|','icon_neutral.gif','Neutral');
INSERT INTO `phpbb_smilies` VALUES (41,':neutral:','icon_neutral.gif','Neutral');
INSERT INTO `phpbb_smilies` VALUES (42,':mrgreen:','icon_mrgreen.gif','Mr. Green');

--
-- Table structure for table `phpbb_themes`
--

CREATE TABLE `phpbb_themes` (
  `themes_id` mediumint(8) unsigned NOT NULL auto_increment,
  `template_name` varchar(30) NOT NULL default '',
  `style_name` varchar(30) NOT NULL default '',
  `head_stylesheet` varchar(100) default NULL,
  `body_background` varchar(100) default NULL,
  `body_bgcolor` varchar(6) default NULL,
  `body_text` varchar(6) default NULL,
  `body_link` varchar(6) default NULL,
  `body_vlink` varchar(6) default NULL,
  `body_alink` varchar(6) default NULL,
  `body_hlink` varchar(6) default NULL,
  `tr_color1` varchar(6) default NULL,
  `tr_color2` varchar(6) default NULL,
  `tr_color3` varchar(6) default NULL,
  `tr_class1` varchar(25) default NULL,
  `tr_class2` varchar(25) default NULL,
  `tr_class3` varchar(25) default NULL,
  `th_color1` varchar(6) default NULL,
  `th_color2` varchar(6) default NULL,
  `th_color3` varchar(6) default NULL,
  `th_class1` varchar(25) default NULL,
  `th_class2` varchar(25) default NULL,
  `th_class3` varchar(25) default NULL,
  `td_color1` varchar(6) default NULL,
  `td_color2` varchar(6) default NULL,
  `td_color3` varchar(6) default NULL,
  `td_class1` varchar(25) default NULL,
  `td_class2` varchar(25) default NULL,
  `td_class3` varchar(25) default NULL,
  `fontface1` varchar(50) default NULL,
  `fontface2` varchar(50) default NULL,
  `fontface3` varchar(50) default NULL,
  `fontsize1` tinyint(4) default NULL,
  `fontsize2` tinyint(4) default NULL,
  `fontsize3` tinyint(4) default NULL,
  `fontcolor1` varchar(6) default NULL,
  `fontcolor2` varchar(6) default NULL,
  `fontcolor3` varchar(6) default NULL,
  `span_class1` varchar(25) default NULL,
  `span_class2` varchar(25) default NULL,
  `span_class3` varchar(25) default NULL,
  `img_size_poll` smallint(5) unsigned default NULL,
  `img_size_privmsg` smallint(5) unsigned default NULL,
  PRIMARY KEY  (`themes_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_themes`
--


INSERT INTO `phpbb_themes` VALUES (1,'subSilver','subSilver','subSilver.css','','E5E5E5','000000','006699','5493B4','','DD6900','EFEFEF','DEE3E7','D1D7DC','','','','98AAB1','006699','FFFFFF','cellpic1.gif','cellpic3.gif','cellpic2.jpg','FAFAFA','FFFFFF','','row1','row2','','Verdana, Arial, Helvetica, sans-serif','Trebuchet MS','Courier, \'Courier New\', sans-serif',10,11,12,'444444','006600','FFA34F','','','',NULL,NULL);

--
-- Table structure for table `phpbb_themes_name`
--

CREATE TABLE `phpbb_themes_name` (
  `themes_id` smallint(5) unsigned NOT NULL default '0',
  `tr_color1_name` char(50) default NULL,
  `tr_color2_name` char(50) default NULL,
  `tr_color3_name` char(50) default NULL,
  `tr_class1_name` char(50) default NULL,
  `tr_class2_name` char(50) default NULL,
  `tr_class3_name` char(50) default NULL,
  `th_color1_name` char(50) default NULL,
  `th_color2_name` char(50) default NULL,
  `th_color3_name` char(50) default NULL,
  `th_class1_name` char(50) default NULL,
  `th_class2_name` char(50) default NULL,
  `th_class3_name` char(50) default NULL,
  `td_color1_name` char(50) default NULL,
  `td_color2_name` char(50) default NULL,
  `td_color3_name` char(50) default NULL,
  `td_class1_name` char(50) default NULL,
  `td_class2_name` char(50) default NULL,
  `td_class3_name` char(50) default NULL,
  `fontface1_name` char(50) default NULL,
  `fontface2_name` char(50) default NULL,
  `fontface3_name` char(50) default NULL,
  `fontsize1_name` char(50) default NULL,
  `fontsize2_name` char(50) default NULL,
  `fontsize3_name` char(50) default NULL,
  `fontcolor1_name` char(50) default NULL,
  `fontcolor2_name` char(50) default NULL,
  `fontcolor3_name` char(50) default NULL,
  `span_class1_name` char(50) default NULL,
  `span_class2_name` char(50) default NULL,
  `span_class3_name` char(50) default NULL,
  PRIMARY KEY  (`themes_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_themes_name`
--


INSERT INTO `phpbb_themes_name` VALUES (1,'The lightest row colour','The medium row color','The darkest row colour','','','','Border round the whole page','Outer table border','Inner table border','Silver gradient picture','Blue gradient picture','Fade-out gradient on index','Background for quote boxes','All white areas','','Background for topic posts','2nd background for topic posts','','Main fonts','Additional topic title font','Form fonts','Smallest font size','Medium font size','Normal font size (post body etc)','Quote & copyright text','Code text colour','Main table header text colour','','','');

--
-- Table structure for table `phpbb_topics`
--

CREATE TABLE `phpbb_topics` (
  `topic_id` mediumint(8) unsigned NOT NULL auto_increment,
  `forum_id` smallint(8) unsigned NOT NULL default '0',
  `topic_title` char(60) NOT NULL default '',
  `topic_poster` mediumint(8) NOT NULL default '0',
  `topic_time` int(11) NOT NULL default '0',
  `topic_views` mediumint(8) unsigned NOT NULL default '0',
  `topic_replies` mediumint(8) unsigned NOT NULL default '0',
  `topic_status` tinyint(3) NOT NULL default '0',
  `topic_vote` tinyint(1) NOT NULL default '0',
  `topic_type` tinyint(3) NOT NULL default '0',
  `topic_first_post_id` mediumint(8) unsigned NOT NULL default '0',
  `topic_last_post_id` mediumint(8) unsigned NOT NULL default '0',
  `topic_moved_id` mediumint(8) unsigned NOT NULL default '0',
  PRIMARY KEY  (`topic_id`),
  KEY `forum_id` (`forum_id`),
  KEY `topic_moved_id` (`topic_moved_id`),
  KEY `topic_status` (`topic_status`),
  KEY `topic_type` (`topic_type`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_topics`
--


INSERT INTO `phpbb_topics` VALUES (2,1,'Great start!',4,1219060031,48,3,0,0,0,2,5,0);
INSERT INTO `phpbb_topics` VALUES (3,1,'Suggestions!',5,1219106013,54,2,0,0,0,6,8,0);

--
-- Table structure for table `phpbb_topics_watch`
--

CREATE TABLE `phpbb_topics_watch` (
  `topic_id` mediumint(8) unsigned NOT NULL default '0',
  `user_id` mediumint(8) NOT NULL default '0',
  `notify_status` tinyint(1) NOT NULL default '0',
  KEY `topic_id` (`topic_id`),
  KEY `user_id` (`user_id`),
  KEY `notify_status` (`notify_status`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_topics_watch`
--



--
-- Table structure for table `phpbb_user_group`
--

CREATE TABLE `phpbb_user_group` (
  `group_id` mediumint(8) NOT NULL default '0',
  `user_id` mediumint(8) NOT NULL default '0',
  `user_pending` tinyint(1) default NULL,
  KEY `group_id` (`group_id`),
  KEY `user_id` (`user_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_user_group`
--


INSERT INTO `phpbb_user_group` VALUES (1,-1,0);
INSERT INTO `phpbb_user_group` VALUES (2,2,0);
INSERT INTO `phpbb_user_group` VALUES (3,3,0);
INSERT INTO `phpbb_user_group` VALUES (5,4,0);
INSERT INTO `phpbb_user_group` VALUES (6,5,0);

--
-- Table structure for table `phpbb_users`
--

CREATE TABLE `phpbb_users` (
  `user_id` mediumint(8) NOT NULL default '0',
  `user_active` tinyint(1) default '1',
  `username` varchar(25) NOT NULL default '',
  `user_password` varchar(32) NOT NULL default '',
  `user_session_time` int(11) NOT NULL default '0',
  `user_session_page` smallint(5) NOT NULL default '0',
  `user_lastvisit` int(11) NOT NULL default '0',
  `user_regdate` int(11) NOT NULL default '0',
  `user_level` tinyint(4) default '0',
  `user_posts` mediumint(8) unsigned NOT NULL default '0',
  `user_timezone` decimal(5,2) NOT NULL default '0.00',
  `user_style` tinyint(4) default NULL,
  `user_lang` varchar(255) default NULL,
  `user_dateformat` varchar(14) NOT NULL default 'd M Y H:i',
  `user_new_privmsg` smallint(5) unsigned NOT NULL default '0',
  `user_unread_privmsg` smallint(5) unsigned NOT NULL default '0',
  `user_last_privmsg` int(11) NOT NULL default '0',
  `user_login_tries` smallint(5) unsigned NOT NULL default '0',
  `user_last_login_try` int(11) NOT NULL default '0',
  `user_emailtime` int(11) default NULL,
  `user_viewemail` tinyint(1) default NULL,
  `user_attachsig` tinyint(1) default NULL,
  `user_allowhtml` tinyint(1) default '1',
  `user_allowbbcode` tinyint(1) default '1',
  `user_allowsmile` tinyint(1) default '1',
  `user_allowavatar` tinyint(1) NOT NULL default '1',
  `user_allow_pm` tinyint(1) NOT NULL default '1',
  `user_allow_viewonline` tinyint(1) NOT NULL default '1',
  `user_notify` tinyint(1) NOT NULL default '1',
  `user_notify_pm` tinyint(1) NOT NULL default '0',
  `user_popup_pm` tinyint(1) NOT NULL default '0',
  `user_rank` int(11) default '0',
  `user_avatar` varchar(100) default NULL,
  `user_avatar_type` tinyint(4) NOT NULL default '0',
  `user_email` varchar(255) default NULL,
  `user_icq` varchar(15) default NULL,
  `user_website` varchar(100) default NULL,
  `user_from` varchar(100) default NULL,
  `user_sig` text,
  `user_sig_bbcode_uid` varchar(10) default NULL,
  `user_aim` varchar(255) default NULL,
  `user_yim` varchar(255) default NULL,
  `user_msnm` varchar(255) default NULL,
  `user_occ` varchar(100) default NULL,
  `user_interests` varchar(255) default NULL,
  `user_actkey` varchar(32) default NULL,
  `user_newpasswd` varchar(32) default NULL,
  PRIMARY KEY  (`user_id`),
  KEY `user_session_time` (`user_session_time`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_users`
--


INSERT INTO `phpbb_users` VALUES (-1,0,'Anonymous','',0,0,0,1216407089,0,0,0.00,NULL,'','',0,0,0,0,0,NULL,0,0,1,1,1,1,0,1,0,1,0,NULL,'',0,'','','','','',NULL,'','','','','','','');
INSERT INTO `phpbb_users` VALUES (2,1,'Ryan Clark','7b606febad2c85acc18b8859afeedbb6',1219850285,0,1219698558,1216407089,1,2,0.00,1,'english','d M Y h:i a',0,0,0,0,0,NULL,0,0,0,1,1,1,1,0,0,1,1,2,'',0,'ryan@grubbygames.com','','','','','','','','','','','','');
INSERT INTO `phpbb_users` VALUES (3,1,'Oliver','867c160dc77172b9ba44f76008862f8f',1219793877,0,1219793877,1216416595,0,0,0.00,1,'english','D M d, Y g:i a',0,0,0,0,0,NULL,0,1,0,1,1,1,1,1,0,1,1,2,'',0,'oliver@grubbygames.com','','','','','','','','','','','',NULL);
INSERT INTO `phpbb_users` VALUES (5,1,'Kyugesu','f02efd314f1bbaa8ff3906f40ff7565d',1219107142,0,1219103825,1219089680,0,3,0.00,1,'english','D M d, Y g:i a',0,0,0,0,0,NULL,0,1,0,1,1,1,1,1,0,1,1,0,'',0,'sonicmp11@hotmail.com','','','Behind you.','','','','','sonicmp11@hotmail.com','Games, Game design, Boredom, School, MMORPGs, Incredibots, Anime,  other boring shit.','Anime :D','',NULL);
INSERT INTO `phpbb_users` VALUES (4,1,'Mushisbeast','2bc59c72a19d4d297cc39acd6326abcf',1219383249,0,1219302373,1219059613,0,2,0.00,1,'english','D M d, Y g:i a',0,0,0,0,0,NULL,0,1,0,1,1,1,1,1,0,1,1,0,'',0,'mushisbeast@hotmail.com','','','','','','','','','','','',NULL);

--
-- Table structure for table `phpbb_vote_desc`
--

CREATE TABLE `phpbb_vote_desc` (
  `vote_id` mediumint(8) unsigned NOT NULL auto_increment,
  `topic_id` mediumint(8) unsigned NOT NULL default '0',
  `vote_text` text NOT NULL,
  `vote_start` int(11) NOT NULL default '0',
  `vote_length` int(11) NOT NULL default '0',
  PRIMARY KEY  (`vote_id`),
  KEY `topic_id` (`topic_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_vote_desc`
--



--
-- Table structure for table `phpbb_vote_results`
--

CREATE TABLE `phpbb_vote_results` (
  `vote_id` mediumint(8) unsigned NOT NULL default '0',
  `vote_option_id` tinyint(4) unsigned NOT NULL default '0',
  `vote_option_text` varchar(255) NOT NULL default '',
  `vote_result` int(11) NOT NULL default '0',
  KEY `vote_option_id` (`vote_option_id`),
  KEY `vote_id` (`vote_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_vote_results`
--



--
-- Table structure for table `phpbb_vote_voters`
--

CREATE TABLE `phpbb_vote_voters` (
  `vote_id` mediumint(8) unsigned NOT NULL default '0',
  `vote_user_id` mediumint(8) NOT NULL default '0',
  `vote_user_ip` char(8) NOT NULL default '',
  KEY `vote_id` (`vote_id`),
  KEY `vote_user_id` (`vote_user_id`),
  KEY `vote_user_ip` (`vote_user_ip`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_vote_voters`
--



--
-- Table structure for table `phpbb_words`
--

CREATE TABLE `phpbb_words` (
  `word_id` mediumint(8) unsigned NOT NULL auto_increment,
  `word` char(100) NOT NULL default '',
  `replacement` char(100) NOT NULL default '',
  PRIMARY KEY  (`word_id`)
) TYPE=MyISAM;

--
-- Dumping data for table `phpbb_words`
--



