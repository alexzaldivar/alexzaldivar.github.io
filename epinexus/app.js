(() => {
  'use strict';

  const navigation = document.querySelector('.main-nav');
  const menuButton = document.querySelector('.menu-toggle');
  if (navigation && menuButton) {
    menuButton.hidden = false;
    document.documentElement.classList.add('nav-ready');
    const closeMenu = () => {
      navigation.classList.remove('is-open');
      menuButton.setAttribute('aria-expanded', 'false');
    };
    menuButton.addEventListener('click', () => {
      const isOpen = menuButton.getAttribute('aria-expanded') === 'true';
      menuButton.setAttribute('aria-expanded', String(!isOpen));
      navigation.classList.toggle('is-open', !isOpen);
    });
    navigation.querySelectorAll('a').forEach(link => link.addEventListener('click', closeMenu));
    document.addEventListener('keydown', event => {
      if (event.key === 'Escape' && menuButton.getAttribute('aria-expanded') === 'true') {
        closeMenu();
        menuButton.focus();
      }
    });
    document.addEventListener('click', event => {
      if (!event.target.closest('.site-header')) closeMenu();
    });
    window.matchMedia('(min-width: 651px)').addEventListener('change', closeMenu);
  }

  const tabs = [...document.querySelectorAll('.service-tab')];
  const panels = [...document.querySelectorAll('.service-panel')];
  const tabList = document.querySelector('.service-tabs');
  const showTab = (index, focus = false) => {
    tabs.forEach((tab, i) => {
      const active = i === index;
      tab.setAttribute('aria-selected', String(active));
      tab.tabIndex = active ? 0 : -1;
      const panel = document.getElementById(tab.dataset.panel);
      if (panel) panel.hidden = !active;
    });
    if (focus) tabs[index].focus();
  };
  if (tabs.length && panels.length && tabList) {
    tabList.setAttribute('role', 'tablist');
    tabList.setAttribute('aria-orientation', 'vertical');
    panels.forEach(panel => {
      panel.setAttribute('role', 'tabpanel');
      panel.tabIndex = 0;
    });
    tabs.forEach((tab, index) => {
      tab.setAttribute('role', 'tab');
      tab.setAttribute('aria-controls', tab.dataset.panel);
      tab.addEventListener('click', () => showTab(index));
      tab.addEventListener('keydown', event => {
        let next;
        if (event.key === 'ArrowDown') next = (index + 1) % tabs.length;
        if (event.key === 'ArrowUp') next = (index - 1 + tabs.length) % tabs.length;
        if (event.key === 'Home') next = 0;
        if (event.key === 'End') next = tabs.length - 1;
        if (next !== undefined) {
          event.preventDefault();
          showTab(next, true);
        }
      });
    });
    showTab(0);
    document.documentElement.classList.add('tabs-ready');
  }

  const projectArea = document.querySelector('#project-area');
  document.querySelectorAll('[data-interest]').forEach(link => {
    link.addEventListener('click', () => {
      if (projectArea) projectArea.value = link.dataset.interest;
    });
  });

  const contactForm = document.querySelector('.contact-form');
  if (contactForm && projectArea) {
    contactForm.addEventListener('submit', event => {
      event.preventDefault();
      const summary = document.querySelector('#project-summary').value.trim();
      const subject = `${contactForm.dataset.brand} | ${projectArea.value}`;
      const body = `${contactForm.dataset.greeting}\n\n${contactForm.dataset.introduction} ${projectArea.value.toLowerCase()}.\n\n${summary}\n\n${contactForm.dataset.signoff}`;
      window.location.href = `${contactForm.getAttribute('action')}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;
    });
  }

  const copyButton = document.querySelector('.copy-email');
  const copyStatus = document.querySelector('.copy-status');
  if (copyButton && copyStatus && navigator.clipboard && window.isSecureContext) {
    copyButton.hidden = false;
    copyButton.addEventListener('click', async () => {
      try {
        await navigator.clipboard.writeText(document.querySelector('.contact-email').textContent.trim());
        copyStatus.textContent = copyButton.dataset.success;
      } catch {
        copyStatus.textContent = copyButton.dataset.error;
      }
    });
  }

  const year = document.querySelector('#year');
  if (year) year.textContent = new Date().getFullYear();
})();

