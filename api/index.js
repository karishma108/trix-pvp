const express = require("express");
const { ethers } = require("ethers");
require("dotenv").config();

const app = express();
app.use(express.json());

// Connect to blockchain
const provider = new ethers.providers.JsonRpcProvider(process.env.RPC_URL);
const wallet = new ethers.Wallet(process.env.PRIVATE_KEY, provider);

const playGameAbi = require("./PlayGameABI.json");
const playGame = new ethers.Contract(process.env.PLAYGAME_ADDRESS, playGameAbi, wallet);

app.post("/match/result", async (req, res) => {
    const { matchId, winner } = req.body;
    try {
        const tx = await playGame.submitResult(matchId, winner);
        await tx.wait();
        res.json({ status: "Success", txHash: tx.hash });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.listen(3000, () => console.log("API running on port 3000"));
