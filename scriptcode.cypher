CREATE
// Gêneros
(action:Genre {name: "Action"}),
(comedy:Genre {name: "Comedy"}),
(horror:Genre {name: "Horror"}),

// Filmes
(whiteChicks:Movie {title: "White Chicks"}),
(fastFurious:Movie {title: "Fast and Furious"}),
(itMovie:Movie {title: "It"}),
(annabelle:Movie {title: "Annabelle"}),

// Séries
(theBoys:Series {title: "The Boys"}),
(laCasa:Series {title: "La Casa de Papel"}),
(strangerThings:Series {title: "Stranger Things"}),
(breakingBad:Series {title: "Breaking Bad"}),
(squidGame:Series {title: "Squid Game (Round 6)"}),
(walkingDead:Series {title: "The Walking Dead"}),

// Usuários
(:User {name: "Rafael", age: 24})-[:WATCHED {rating: 5.0}]->(whiteChicks),
(:User {name: "Sara", age: 22})-[:WATCHED {rating: 4.0}]->(fastFurious),
(:User {name: "Isaac", age: 18})-[:WATCHED {rating: 4.4}]->(itMovie),
(:User {name: "Rose", age: 51})-[:WATCHED {rating: 4.9}]->(strangerThings),
(:User {name: "Luciano", age: 47})-[:WATCHED {rating: 5.0}]->(laCasa),
(:User {name: "Jéssica", age: 26})-[:WATCHED {rating: 3.2}]->(theBoys),
(:User {name: "Guerino", age: 53})-[:WATCHED {rating: 4.9}]->(breakingBad),
(:User {name: "Eliana", age: 45})-[:WATCHED {rating: 4.2}]->(squidGame),
(:User {name: "Ian", age: 21})-[:WATCHED {rating: 5.0}]->(annabelle),
(:User {name: "Isabel", age: 70})-[:WATCHED {rating: 4.5}]->(walkingDead),
(:User {name: "Aluízio", age: 69})-[:WATCHED {rating: 4.8}]->(annabelle),

// Atores
(:Actor {name: "Antony Starr", age: 50})-[:ACTED_IN]->(theBoys),
(:Actor {name: "Úrsula Corberó", age: 36})-[:ACTED_IN]->(laCasa),
(:Actor {name: "Vin Diesel", age: 56})-[:ACTED_IN]->(fastFurious),
(:Actor {name: "Andrew Lincoln", age: 52})-[:ACTED_IN]->(walkingDead),

// Diretores
(:Director {name: "Justin Lin", age: 54})-[:DIRECTED]->(fastFurious),
(:Director {name: "Shawn Levy", age: 57})-[:DIRECTED]->(strangerThings),
(:Director {name: "Vince Gilligan", age: 58})-[:DIRECTED]->(breakingBad),

// Gêneros dos filmes e séries
(whiteChicks)-[:IN_GENRE]->(comedy),
(fastFurious)-[:IN_GENRE]->(action),
(theBoys)-[:IN_GENRE]->(action),
(laCasa)-[:IN_GENRE]->(action),
(breakingBad)-[:IN_GENRE]->(action),
(squidGame)-[:IN_GENRE]->(action),
(walkingDead)-[:IN_GENRE]->(action),
(itMovie)-[:IN_GENRE]->(horror),
(strangerThings)-[:IN_GENRE]->(horror),
(walkingDead)-[:IN_GENRE]->(horror),
(annabelle)-[:IN_GENRE]->(horror);
