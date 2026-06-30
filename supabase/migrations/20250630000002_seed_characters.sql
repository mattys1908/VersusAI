-- Seed characters for Phase 1 search + version picker testing

INSERT INTO characters (name, universe, version_type, version_label, search_aliases) VALUES
-- Spider-Man
('Spider-Man', 'Marvel', 'composite', 'Composite (All Versions)', ARRAY['spidey', 'peter parker', 'web-slinger']),
('Spider-Man', 'Marvel', 'specific', '616 Comics', ARRAY['spidey', 'peter parker']),
('Spider-Man', 'Marvel', 'specific', 'MCU (Tom Holland)', ARRAY['tom holland', 'mcu spiderman']),
('Spider-Man', 'Marvel', 'specific', 'PS5 Game', ARRAY['insomniac spiderman']),

-- Batman
('Batman', 'DC', 'composite', 'Composite (All Versions)', ARRAY['bruce wayne', 'dark knight']),
('Batman', 'DC', 'specific', 'Comics (Post-Crisis)', ARRAY['bruce wayne']),
('Batman', 'DC', 'specific', 'DCEU', ARRAY['ben affleck batman']),
('Batman', 'DC', 'specific', 'Arkhamverse', ARRAY['arkham batman']),

-- Superman
('Superman', 'DC', 'composite', 'Composite (All Versions)', ARRAY['clark kent', 'man of steel']),
('Superman', 'DC', 'specific', 'Post-Crisis Comics', ARRAY['clark kent']),
('Superman', 'DC', 'specific', 'DCEU', ARRAY['henry cavill superman']),

-- Goku
('Goku', 'Anime', 'composite', 'Composite (All Versions)', ARRAY['kakarot', 'son goku']),
('Goku', 'Anime', 'specific', 'Dragon Ball Z', ARRAY['dbz goku']),
('Goku', 'Anime', 'specific', 'Dragon Ball Super', ARRAY['dbs goku']),

-- Vegeta
('Vegeta', 'Anime', 'composite', 'Composite (All Versions)', ARRAY['prince vegeta']),
('Vegeta', 'Anime', 'specific', 'Dragon Ball Z', ARRAY['dbz vegeta']),
('Vegeta', 'Anime', 'specific', 'Dragon Ball Super', ARRAY['dbs vegeta']),

-- Naruto
('Naruto Uzumaki', 'Anime', 'composite', 'Composite (All Versions)', ARRAY['naruto', 'seventh hokage']),
('Naruto Uzumaki', 'Anime', 'specific', 'Shippuden', ARRAY['naruto shippuden']),
('Naruto Uzumaki', 'Anime', 'specific', 'Boruto Era', ARRAY['adult naruto']),

-- Master Chief
('Master Chief', 'Game', 'composite', 'Composite (All Versions)', ARRAY['john-117', 'chief']),
('Master Chief', 'Game', 'specific', 'Halo CE - Halo 3', ARRAY['halo 3 chief']),
('Master Chief', 'Game', 'specific', 'Halo Infinite', ARRAY['infinite chief']),

-- Kratos
('Kratos', 'Game', 'composite', 'Composite (All Versions)', ARRAY['ghost of sparta']),
('Kratos', 'Game', 'specific', 'God of War (2018)', ARRAY['gow 2018 kratos']),
('Kratos', 'Game', 'specific', 'Greek Era', ARRAY['god of war 3 kratos']),

-- Hulk
('Hulk', 'Marvel', 'composite', 'Composite (All Versions)', ARRAY['bruce banner', 'green goliath']),
('Hulk', 'Marvel', 'specific', '616 Comics', ARRAY['world war hulk']),
('Hulk', 'Marvel', 'specific', 'MCU', ARRAY['mcu hulk']),

-- Iron Man
('Iron Man', 'Marvel', 'composite', 'Composite (All Versions)', ARRAY['tony stark']),
('Iron Man', 'Marvel', 'specific', '616 Comics', ARRAY['model prime']),
('Iron Man', 'Marvel', 'specific', 'MCU', ARRAY['tony stark mcu']),

-- Wonder Woman
('Wonder Woman', 'DC', 'composite', 'Composite (All Versions)', ARRAY['diana prince']),
('Wonder Woman', 'DC', 'specific', 'Rebirth Comics', ARRAY['rebirth wonder woman']),
('Wonder Woman', 'DC', 'specific', 'DCEU', ARRAY['gal gadot wonder woman']),

-- Luffy
('Monkey D. Luffy', 'Anime', 'composite', 'Composite (All Versions)', ARRAY['luffy', 'straw hat']),
('Monkey D. Luffy', 'Anime', 'specific', 'Wano Arc', ARRAY['gear 5 luffy']),
('Monkey D. Luffy', 'Anime', 'specific', 'Pre-Timeskip', ARRAY['east blue luffy'])

ON CONFLICT DO NOTHING;
