document.addEventListener("turbo:load", () => {
  const input = document.getElementById("user_img");
  const preview = document.getElementById("img_prev");

  if (!input || !preview) return;

  input.addEventListener("change", (e) => {
    const file = e.target.files[0];
    if (!file) return;

    preview.src = URL.createObjectURL(file);
  });
});