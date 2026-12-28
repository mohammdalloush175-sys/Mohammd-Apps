const versionElement = document.getElementById('version');
const dateElement = document.getElementById('release-date');
const notesElement = document.getElementById('release-notes');
const downloadElement = document.getElementById('download-latest');
const messageElement = document.getElementById('message');

fetch('/update.json', { cache: 'no-store' })
  .then((response) => {
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    return response.json();
  })
  .then((release) => {
    versionElement.textContent = `${release.versionName} • build ${release.versionCode}`;
    const publishedAt = new Date(release.publishedAt);
    const publicationDate = Number.isNaN(publishedAt.getTime())
      ? release.publishedAt
      : new Intl.DateTimeFormat('ar', { dateStyle: 'long', timeZone: 'UTC' }).format(publishedAt);
    dateElement.textContent = release.publishedAt ? `تاريخ النشر: ${publicationDate} (UTC)` : '';
    notesElement.textContent = release.releaseNotes || '';
    if (release.downloadUrl) downloadElement.href = release.downloadUrl;
  })
  .catch((error) => {
    console.error(error);
    versionElement.textContent = 'أحدث نسخة متوفرة';
    messageElement.textContent = 'تعذر قراءة معلومات الإصدار، لكن يمكنك استخدام زر التنزيل.';
  });
