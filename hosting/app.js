const match = location.pathname.match(/^\/friend\/([A-Za-z0-9-]+)\/?$/);
const raw = match ? decodeURIComponent(match[1]) : '';
const normalized = raw.toUpperCase().replace(/[^A-Z0-9]/g, '');
const valid = /^[A-HJ-NP-RT-VWXYZ2346789]{8}$/.test(normalized);
const formatted = valid ? `${normalized.slice(0, 4)}-${normalized.slice(4)}` : 'كود غير صالح';
const codeElement = document.getElementById('friend-code');
const openButton = document.getElementById('open-app');
const copyButton = document.getElementById('copy-code');
const message = document.getElementById('message');
codeElement.textContent = formatted;
if (valid) openButton.href = `kanasta://friend/${encodeURIComponent(normalized)}`;
else { openButton.removeAttribute('href'); openButton.setAttribute('aria-disabled', 'true'); copyButton.disabled = true; }
copyButton.addEventListener('click', async () => {
  if (!valid) return;
  try { await navigator.clipboard.writeText(formatted); message.textContent = 'تم نسخ كود الصداقة'; }
  catch { message.textContent = 'تعذر النسخ؛ حدّد الكود وانسخه يدويًا'; }
});
