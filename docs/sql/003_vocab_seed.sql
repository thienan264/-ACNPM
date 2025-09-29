-- Topic
INSERT INTO vocab_topics(name,level) VALUES ('Food','Beginner');
INSERT INTO vocab_topics(name,level) VALUES ('Travel','Beginner');

-- Vocabulary
INSERT INTO vocabulary(topic_id,word,meaning,example,part_of_speech,phonetic,image_url) VALUES
(1,'apple','quả táo','I eat an apple every morning.','noun','/ˈæp.l̩/','/images/apple.png'),
(1,'bread','bánh mì','She bought a loaf of bread.','noun','/bred/','/images/bread.png'),
(2,'ticket','vé','I bought a train ticket to Hanoi.','noun','/ˈtɪk.ɪt/','/images/ticket.png'),
(2,'hotel','khách sạn','We stayed at a hotel near the beach.','noun','/hoʊˈtel/','/images/hotel.png');
