// Navigation toggle for mobile menu
function initNavToggle() {
    const btn = document.getElementById('nav-toggle');
    const mobile = document.getElementById('mobile-nav');
    if (btn && mobile) {
        btn.addEventListener('click', () => {
            mobile.classList.toggle('hidden');
        });
    }
}

// Tab switching functionality for Services page
function switchTab(tab) {
    const servicesTab = document.getElementById('tab-services');
    const schemesTab = document.getElementById('tab-schemes');
    const btnServices = document.getElementById('btn-services');
    const btnSchemes = document.getElementById('btn-schemes');

    if (!servicesTab || !schemesTab || !btnServices || !btnSchemes) return;

    if (tab === 'services') {
        servicesTab.classList.remove('hidden');
        servicesTab.classList.add('block');
        schemesTab.classList.add('hidden');
        btnServices.classList.add('tab-active');
        btnServices.classList.remove('text-slate-600');
        btnSchemes.classList.remove('tab-active');
        btnSchemes.classList.add('text-slate-600');
    } else {
        servicesTab.classList.add('hidden');
        servicesTab.classList.remove('block');
        schemesTab.classList.remove('hidden');
        btnServices.classList.remove('tab-active');
        btnServices.classList.add('text-slate-600');
        btnSchemes.classList.add('tab-active');
        btnSchemes.classList.remove('text-slate-600');
    }
}

// Contact form submission handler
function handleFormSubmit(event) {
    event.preventDefault();
    
    const name = document.getElementById('name').value;
    const mobile = document.getElementById('mobile').value;
    const message = document.getElementById('message').value;

    // Simple validation check (Mobile)
    if (mobile.length !== 10) {
        alert("कृपया १० अंकी वैध मोबाईल नंबर टाका.");
        return;
    }

    // Alert Simulation
    alert(`धन्यवाद ${name}! तुमचा संदेश आम्हाला मिळाला आहे. आम्ही लवकरच तुमच्याशी ${mobile} या नंबरवर संपर्क साधू.`);
    
    // Reset form
    document.getElementById('contactForm').reset();
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    initNavToggle();
    
    // Initialize services tab
    const btnServices = document.getElementById('btn-services');
    if (btnServices) {
        switchTab('services');
    }
});
