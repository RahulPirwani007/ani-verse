const express = require("express");
const app = express();

const animeData = require("./data/episodes");

app.get("/anime/:id", (req, res) => {
  const id = Number(req.params.id);

  const anime = animeData.find((item) => item.id === id);

  if (!anime) {
    return res.status(404).json({
      message: "Anime not found",
    });
  }

  res.json(anime);
});

app.listen(3000, () => {
  console.log("Server running");
});
