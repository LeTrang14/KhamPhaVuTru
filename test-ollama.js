const { generateAnswer } = require("./server/services/ollamaService");

console.log("Bat dau goi Qwen...");

generateAnswer(
    "Trai Dat la gi? Tra loi ngan.",
    (token) => {
        process.stdout.write(token);
    }
)
.then((answer) => {
    console.log("\n\nHOAN TAT:", answer.length, "ky tu");
})
.catch((error) => {
    console.error("\nLOI:", error);
});