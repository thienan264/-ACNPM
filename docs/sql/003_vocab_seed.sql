-- Topic
INSERT INTO vocab_topics(name,level) VALUES ('Food','Beginner');
INSERT INTO vocab_topics(name,level) VALUES ('Travel','Beginner');

-- Vocabulary
INSERT INTO vocabulary(topic_id,word,meaning,example,part_of_speech,phonetic,image_url) VALUES
(1,'apple','quả táo','I eat an apple every morning.','noun','/ˈæp.l̩/','/images/apple.png'),
(1,'bread','bánh mì','She bought a loaf of bread.','noun','/bred/','/images/bread.png'),
(2,'ticket','vé','I bought a train ticket to Hanoi.','noun','/ˈtɪk.ɪt/','/images/ticket.png'),
(2,'hotel','khách sạn','We stayed at a hotel near the beach.','noun','/hoʊˈtel/','/images/hotel.png');
(1,'rice','cơm','We eat rice every day.','noun','/raɪs/','/images/rice.png'),
(1,'chicken','gà','She likes fried chicken.','noun','/ˈtʃɪk.ɪn/','/images/chicken.png'),
(1,'milk','sữa','He drinks a glass of milk in the morning.','noun','/mɪlk/','/images/milk.png'),
(1,'water','nước','I need some water, please.','noun','/ˈwɔː.tər/','/images/water.png'),
(2,'airport','sân bay','We arrived at the airport early.','noun','/ˈeə.pɔːt/','/images/airport.png'),
(2,'bus','xe buýt','I take the bus to work every day.','noun','/bʌs/','/images/bus.png'),
(2,'map','bản đồ','He looked at the map to find the hotel.','noun','/mæp/','/images/map.png'),
(2,'passport','hộ chiếu','Don’t forget your passport when you travel.','noun','/ˈpɑːs.pɔːt/','/images/passport.png');
(1,'egg','trứng','She cooked two eggs for breakfast.','noun','/eɡ/','/images/egg.png'),
(1,'fish','cá','He likes grilled fish for dinner.','noun','/fɪʃ/','/images/fish.png'),
(1,'cheese','pho mát','Would you like some cheese with your bread?','noun','/tʃiːz/','/images/cheese.png'),
(1,'banana','chuối','Monkeys love eating bananas.','noun','/bəˈnɑː.nə/','/images/banana.png');
(2,'train','tàu hỏa','We took the train to the next city.','noun','/treɪn/','/images/train.png'),
(2,'beach','bãi biển','They are relaxing on the beach.','noun','/biːtʃ/','/images/beach.png'),
(2,'suitcase','va li','She packed her clothes into the suitcase.','noun','/ˈsuːt.keɪs/','/images/suitcase.png'),
(2,'guide','hướng dẫn viên','Our tour guide showed us around the city.','noun','/ɡaɪd/','/images/guide.png');
