/**
 * Dark / Light theme toggle with localStorage persistence
 */
(function () {
    const STORAGE_KEY = 'ems-theme';

    function getChartTheme() {
        const dark = document.documentElement.getAttribute('data-theme') === 'dark';
        return {
            text: dark ? '#94a3b8' : '#64748b',
            grid: dark ? 'rgba(51, 65, 85, 0.85)' : 'rgba(226, 232, 240, 0.9)',
            legend: dark ? '#e2e8f0' : '#334155'
        };
    }

    window.getEmsChartTheme = getChartTheme;

    window.emsChartRegistry = window.emsChartRegistry || [];

    window.registerEmsChart = function (chart) {
        if (chart) window.emsChartRegistry.push(chart);
    };

    window.refreshEmsCharts = function () {
        const t = getChartTheme();
        window.emsChartRegistry.forEach(function (chart) {
            if (!chart || !chart.options) return;
            if (chart.options.plugins && chart.options.plugins.legend && chart.options.plugins.legend.labels) {
                chart.options.plugins.legend.labels.color = t.legend;
            }
            if (chart.options.scales) {
                Object.keys(chart.options.scales).forEach(function (axis) {
                    const scale = chart.options.scales[axis];
                    if (!scale) return;
                    if (scale.ticks) scale.ticks.color = t.text;
                    if (scale.grid) scale.grid.color = t.grid;
                });
            }
            chart.update();
        });
    };

    function applyTheme(theme) {
        document.documentElement.setAttribute('data-theme', theme);
        document.body && document.body.setAttribute('data-theme', theme);
        const icon = document.getElementById('themeIcon');
        const label = document.getElementById('themeLabel');
        if (icon) {
            icon.className = theme === 'dark' ? 'fas fa-sun' : 'fas fa-moon';
        }
        if (label) {
            label.textContent = theme === 'dark' ? 'Light Mode' : 'Dark Mode';
        }
        if (typeof window.refreshEmsCharts === 'function') {
            window.refreshEmsCharts();
        }
    }

    function getPreferred() {
        const saved = localStorage.getItem(STORAGE_KEY);
        if (saved === 'dark' || saved === 'light') return saved;
        return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
    }

    window.toggleTheme = function () {
        const current = document.documentElement.getAttribute('data-theme') || 'light';
        const next = current === 'dark' ? 'light' : 'dark';
        localStorage.setItem(STORAGE_KEY, next);
        applyTheme(next);
    };

    document.addEventListener('DOMContentLoaded', function () {
        applyTheme(getPreferred());
    });

    applyTheme(getPreferred());
})();
