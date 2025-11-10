import * as functions from "firebase-functions";
import * as admin from "firebase-admin";
import axios from "axios";

admin.initializeApp();

const LIBRETRANSLATE_URL = "https://translate.argosopentech.com/translate"; // 👈 THAY THẾ BẰNG URL CỦA BẠN

// Kích hoạt khi có một document review mới được tạo
export const translateReviewComment = functions.firestore
  .document("products/{productId}/reviews/{reviewId}")
  .onCreate(async (snapshot, context) => {
    const reviewData = snapshot.data();

    // Kiểm tra xem có comment và ngôn ngữ gốc không
    if (!reviewData.comment || !reviewData.originalLanguage) {
      console.log("Không tìm thấy comment hoặc ngôn ngữ gốc.");
      return null;
    }

    const originalLang = reviewData.originalLanguage; // ví dụ: "vi"
    const commentText = reviewData.comment[originalLang]; // Lấy nội dung comment gốc

    // Nếu không có nội dung thì không làm gì cả
    if (!commentText) {
      console.log("Nội dung comment gốc trống.");
      return null;
    }

    // Xác định ngôn ngữ đích
    const targetLang = originalLang === "vi" ? "en" : "vi";
    const targetField = `comment.${targetLang}`; // ví dụ: "comment.en"

    try {
      // Gọi API LibreTranslate
      const response = await axios.post(LIBRETRANSLATE_URL, {
        q: commentText,
        source: originalLang,
        target: targetLang,
        format: "text",
      });

      const translatedText = response.data.translatedText;

      if (translatedText) {
        console.log(`Bản dịch: ${translatedText}`);
        return snapshot.ref.update({ [targetField]: translatedText });
      } else {
        console.error("API LibreTranslate không trả về bản dịch.");
        return null;
      }
    } catch (error) {
      console.error("Lỗi khi gọi API LibreTranslate:", error);
      return null;
    }
  });