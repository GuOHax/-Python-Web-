/* 微课学堂 - 主JS */

// 消息自动消失
document.querySelectorAll('.mc-alert').forEach(el => {
  setTimeout(() => {
    const bsAlert = bootstrap.Alert.getOrCreateInstance(el);
    bsAlert.close();
  }, 4000);
});

// 测验计时器
const timerEl = document.getElementById('exam-timer');
if (timerEl) {
  let remaining = parseInt(timerEl.dataset.seconds || '0', 10) * 60;
  const examForm = document.getElementById('exam-form');
  const interval = setInterval(() => {
    remaining--;
    const m = Math.floor(remaining / 60).toString().padStart(2, '0');
    const s = (remaining % 60).toString().padStart(2, '0');
    timerEl.textContent = m + ':' + s;
    if (remaining <= 60) timerEl.classList.add('danger');
    if (remaining <= 0) {
      clearInterval(interval);
      if (examForm) examForm.submit();
    }
  }, 1000);
}

// 题目类型切换（创建题目页）
const qTypeSelect = document.getElementById('id_question_type');
if (qTypeSelect) {
  function toggleOptionFields() {
    const val = qTypeSelect.value;
    const objOpts = document.getElementById('objective-options');
    const judgeOpts = document.getElementById('judge-options');
    const subjectiveNote = document.getElementById('subjective-note');
    if (objOpts) objOpts.style.display = (val === 'single' || val === 'multi') ? '' : 'none';
    if (judgeOpts) judgeOpts.style.display = (val === 'judge') ? '' : 'none';
    if (subjectiveNote) subjectiveNote.style.display = (val === 'subjective') ? '' : 'none';
  }
  qTypeSelect.addEventListener('change', toggleOptionFields);
  toggleOptionFields();
}

// 题目选择（组卷页）
const selectAllBtn = document.getElementById('select-all-btn');
if (selectAllBtn) {
  selectAllBtn.addEventListener('click', () => {
    document.querySelectorAll('input[name="question_ids"]').forEach(cb => { cb.checked = true; });
  });
}
