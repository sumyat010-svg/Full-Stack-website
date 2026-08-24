// ===== Plates Meal Main JavaScript =====

// ===== COOKIE HELPER FUNCTIONS =====
function setCookie(name, value, days) {
    const date = new Date();
    date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
    const expires = "expires=" + date.toUTCString();
    document.cookie = name + "=" + encodeURIComponent(value) + ";" + expires + ";path=/;SameSite=Lax";
}

function getCookie(name) {
    const cookieName = name + "=";
    const decodedCookie = decodeURIComponent(document.cookie);
    const cookieArray = decodedCookie.split(';');
    for (let i = 0; i < cookieArray.length; i++) {
        let cookie = cookieArray[i].trim();
        if (cookie.indexOf(cookieName) === 0) {
            return cookie.substring(cookieName.length, cookie.length);
        }
    }
    return null;
}

function deleteCookie(name) {
    document.cookie = name + "=;expires=Thu, 01 Jan 1970 00:00:00 UTC;path=/;SameSite=Lax";
}

document.addEventListener('DOMContentLoaded', function () {

    const apiUrl = window.location.pathname.includes('/Html/')
        ? '../api/foodfusion.php'
        : 'api/foodfusion.php';
    const recipeApiUrl = new URL('../api/recipes.php', window.location.href).href;
    const recipeAssetBase = new URL('../asset/recipes/', window.location.href).href;
    const recipeDetailPage = window.location.pathname.includes('/Html/') ? 'recipe.html' : 'Html/recipe.html';
    const recipeDetailContainer = document.getElementById('recipeDetail');

    function getRecipeImageUrl(imageFileName) {
        if (!imageFileName) {
            return recipeAssetBase + 'default_recipe.jpg';
        }
        return recipeAssetBase + imageFileName;
    }

    if (window.location.protocol === 'file:') {
        console.warn('This page is loaded over file://. The FoodFusion API endpoints require a PHP server. Open pages through an HTTP server such as http://localhost.');
    }

    console.log('main.js loaded', {
        pathname: window.location.pathname,
        apiUrl,
        recipeApiUrl,
        recipeAssetBase,
        recipeDetailPage,
        recipeDetailContainerExists: !!recipeDetailContainer
    });


    function updateNavAuth() {
        const user = JSON.parse(localStorage.getItem('foodfusion_current_user') || 'null');
        const navRight = document.querySelector('.plates-nav-right');

        if (!navRight) return;

        const loginLink = navRight.querySelector('.plates-login-btn');
        const joinLink = navRight.querySelector('.plates-join-btn');
        const existingBadge = navRight.querySelector('.plates-user-badge');
        const existingLogout = navRight.querySelector('.plates-logout-btn');

        if (user) {
            if (loginLink) loginLink.style.display = 'none';
            if (joinLink) joinLink.style.display = 'none';

            if (!existingBadge) {
                const badge = document.createElement('span');
                badge.className = 'plates-user-badge';
                badge.style.cssText = 'display:inline-flex;align-items:center;gap:6px;color:var(--primary);font-weight:600;font-size:0.95rem;white-space:nowrap;';
                badge.innerHTML = `👤 <span>Hi, ${user.firstName}!</span>`;
                navRight.insertBefore(badge, navRight.firstChild);
            } else {
                existingBadge.innerHTML = `👤 <span>Hi, ${user.firstName}!</span>`;
                existingBadge.style.display = 'inline-flex';
            }

            if (!existingLogout) {
                const logoutBtn = document.createElement('button');
                logoutBtn.type = 'button';
                logoutBtn.className = 'plates-logout-btn';
                logoutBtn.textContent = 'Logout';
                logoutBtn.style.cssText = 'border:none;background:var(--primary);color:#111;padding:8px 16px;border-radius:999px;font-weight:600;cursor:pointer;';
                logoutBtn.addEventListener('click', function () {
                    logout();
                });
                navRight.appendChild(logoutBtn);
            } else {
                existingLogout.style.display = 'inline-flex';
            }
        } else {
            if (loginLink) loginLink.style.display = '';
            if (joinLink) joinLink.style.display = '';
            if (existingBadge) existingBadge.remove();
            if (existingLogout) existingLogout.remove();
        }
    }

    function logout() {
        localStorage.removeItem('foodfusion_current_user');
        window.location.href = window.location.pathname.includes('/Html/') ? '../index.html' : 'index.html';
    }

    updateNavAuth();

    // ===== NAVIGATION (Plates Meal) =====
    const hamburger = document.querySelector('.plates-hamburger');
    const navLinks = document.querySelector('.plates-nav-links');
    const navRight = document.querySelector('.plates-nav-right');
    const navContainer = document.querySelector('.plates-nav-container');
    const navbar = document.querySelector('.plates-nav');

    function closeMobileNav() {
        if (hamburger) hamburger.classList.remove('active');
        if (navContainer) navContainer.classList.remove('active');
    }

    if (hamburger) {
        hamburger.addEventListener('click', function () {
            this.classList.toggle('active');
            if (navContainer) navContainer.classList.toggle('active');
        });
    }

    // Close mobile nav on link click
    document.querySelectorAll('.plates-nav-links a, .plates-nav-right a').forEach(link => {
        link.addEventListener('click', closeMobileNav);
    });

    // Navbar scroll effect
    window.addEventListener('scroll', function () {
        if (navbar) {
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        }
    });

    // Active nav link based on current page
    const currentPage = window.location.pathname.split('/').pop() || 'index.html';
    document.querySelectorAll('.plates-nav-links a').forEach(link => {
        const href = link.getAttribute('href');
        const linkPage = href.split('/').pop();
        if (linkPage === currentPage || (currentPage === '' && linkPage === 'index.html')) {
            link.classList.add('active');
        }
    });

    // ===== JOIN US POPUP MODAL =====
    const joinModal = document.getElementById('joinModal');
    const joinBtns = document.querySelectorAll('.plates-join-btn');
    const joinClose = document.getElementById('joinModalClose');
    let joinAutoCloseTimer = null;

    function openJoinModal() {
        if (joinModal) {
            joinModal.classList.add('show');
            clearTimeout(joinAutoCloseTimer);
        }
    }

    function closeJoinModal() {
        if (joinModal) joinModal.classList.remove('show');
        clearTimeout(joinAutoCloseTimer);
    }

    // Auto-show register popup on home page visit
    const path = window.location.pathname.toLowerCase();
    const page = path.split('/').pop() || 'index.html';
    const isHomePage = page === 'index.html' || page === '' || path === '/' || path.endsWith('/') || path.endsWith('/index.html') || path.endsWith('\index.html');

    if (joinModal && isHomePage) {
        setTimeout(function () {
            openJoinModal();
        }, 800);
    }

    // Open on Join Us button click (works on all pages)
    if (joinBtns.length > 0) {
        joinBtns.forEach(function (btn) {
            btn.addEventListener('click', function (e) {
                e.preventDefault();
                openJoinModal();
            });
        });
    }

    if (joinClose) {
        joinClose.addEventListener('click', closeJoinModal);
    }

    // Close modal on overlay click
    if (joinModal) {
        joinModal.addEventListener('click', function (e) {
            if (e.target === this) {
                closeJoinModal();
            }
        });
    }




    // Join form submission
    const joinForm = document.getElementById('joinForm');
    if (joinForm) {
        const joinErrorMsg = document.getElementById('joinError');
        const joinSuccessMsg = document.getElementById('joinSuccess');
        const joinPasswordInput = document.getElementById('joinPassword');
        const joinStrengthBar = joinForm.querySelector('.password-strength-bar');
        let joinSubmitting = false;

        function showJoinError(msg) {
            if (joinErrorMsg) {
                joinErrorMsg.textContent = msg;
                joinErrorMsg.classList.add('show');
            }
            if (joinSuccessMsg) joinSuccessMsg.classList.remove('show');
        }

        function showJoinSuccess(msg) {
            if (joinSuccessMsg) {
                joinSuccessMsg.textContent = msg;
                joinSuccessMsg.classList.add('show');
            }
            if (joinErrorMsg) joinErrorMsg.classList.remove('show');
        }

        function hideJoinMessages() {
            if (joinErrorMsg) joinErrorMsg.classList.remove('show');
            if (joinSuccessMsg) joinSuccessMsg.classList.remove('show');
        }

        // Password strength indicator
        if (joinPasswordInput && joinStrengthBar) {
            joinPasswordInput.addEventListener('input', function () {
                const val = this.value;
                let strength = 0;
                if (val.length >= 6) strength++;
                if (val.length >= 10) strength++;
                if (/[A-Z]/.test(val) && /[0-9]/.test(val)) strength++;
                if (/[^A-Za-z0-9]/.test(val)) strength++;
                joinStrengthBar.className = 'password-strength-bar';
                if (val.length === 0) {
                    joinStrengthBar.style.width = '0';
                } else if (strength <= 1) {
                    joinStrengthBar.classList.add('strength-weak');
                } else if (strength <= 2) {
                    joinStrengthBar.classList.add('strength-medium');
                } else {
                    joinStrengthBar.classList.add('strength-strong');
                }
            });
        }

        function handleJoinSubmit(e) {
            if (e) {
                e.preventDefault();
                e.stopPropagation();
            }

            // Prevent double submission (Chrome fires both click + submit)
            if (joinSubmitting) return;
            joinSubmitting = true;

            var submitBtn = joinForm.querySelector('.plates-submit-btn');
            if (submitBtn) {
                submitBtn.disabled = true;
                submitBtn.textContent = 'Creating Account...';
            }

            var firstName = (document.getElementById('joinFirstName').value || '').trim();
            var lastName = (document.getElementById('joinLastName').value || '').trim();
            var email = (document.getElementById('joinEmail').value || '').trim();
            var password = document.getElementById('joinPassword').value || '';
            var confirmPassword = document.getElementById('joinConfirmPassword').value || '';

            hideJoinMessages();

            if (!firstName || !lastName || !email || !password || !confirmPassword) {
                showJoinError('Please fill in all fields.');
                joinSubmitting = false;
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.textContent = 'Create Account';
                }
                return;
            }

            if (!isValidEmail(email)) {
                showJoinError('Please enter a valid email address.');
                joinSubmitting = false;
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.textContent = 'Create Account';
                }
                return;
            }

            if (password.length < 6) {
                showJoinError('Password must be at least 6 characters long.');
                joinSubmitting = false;
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.textContent = 'Create Account';
                }
                return;
            }

            if (password !== confirmPassword) {
                showJoinError('Passwords do not match.');
                joinSubmitting = false;
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.textContent = 'Create Account';
                }
                return;
            }

            fetch(apiUrl, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    action: 'register',
                    firstName: firstName,
                    lastName: lastName,
                    email: email,
                    password: password
                })
            })
                .then(function (response) { return response.json(); })
                .then(function (result) {
                    joinSubmitting = false;
                    if (submitBtn) {
                        submitBtn.disabled = false;
                        submitBtn.textContent = 'Create Account';
                    }
                    if (result.success) {
                        showJoinSuccess('Account created successfully! Redirecting to login...');
                        joinForm.reset();
                        if (joinStrengthBar) joinStrengthBar.className = 'password-strength-bar';
                        setTimeout(function () {
                            closeJoinModal();
                            window.location.href = window.location.pathname.includes('/Html/') ? 'login.html' : 'Html/login.html';
                        }, 2000);
                    } else {
                        showJoinError(result.message || 'Unable to create account.');
                    }
                })
                .catch(function (err) {
                    console.error('Join form fetch error:', err);
                    joinSubmitting = false;
                    if (submitBtn) {
                        submitBtn.disabled = false;
                        submitBtn.textContent = 'Create Account';
                    }
                    showJoinError('Unable to reach the server right now.');
                });
            return false;
        }

        // Handle submit via submit event
        joinForm.addEventListener('submit', handleJoinSubmit);
    }

    // ===== CAROUSEL =====
    const carouselTrack = document.querySelector('.carousel-track');
    const prevBtn = document.querySelector('.carousel-prev');
    const nextBtn = document.querySelector('.carousel-next');
    const dots = document.querySelectorAll('.carousel-dot');
    let currentSlide = 0;
    let totalSlides = document.querySelectorAll('.carousel-slide').length;
    let autoPlayInterval;

    function goToSlide(index) {
        if (!carouselTrack) return;
        if (index < 0) index = totalSlides - 1;
        if (index >= totalSlides) index = 0;
        currentSlide = index;
        carouselTrack.style.transform = `translateX(-${currentSlide * 100}%)`;
        dots.forEach((dot, i) => {
            dot.classList.toggle('active', i === currentSlide);
        });
    }

    if (prevBtn) {
        prevBtn.addEventListener('click', function () {
            goToSlide(currentSlide - 1);
            resetAutoPlay();
        });
    }

    if (nextBtn) {
        nextBtn.addEventListener('click', function () {
            goToSlide(currentSlide + 1);
            resetAutoPlay();
        });
    }

    dots.forEach((dot, index) => {
        dot.addEventListener('click', function () {
            goToSlide(index);
            resetAutoPlay();
        });
    });

    function startAutoPlay() {
        autoPlayInterval = setInterval(() => {
            goToSlide(currentSlide + 1);
        }, 5000);
    }

    function resetAutoPlay() {
        clearInterval(autoPlayInterval);
        startAutoPlay();
    }

    if (carouselTrack && totalSlides > 0) {
        startAutoPlay();
    }

    // ===== COOKIE CONSENT =====
    const cookieConsent = document.getElementById('cookieConsent');
    const acceptCookies = document.getElementById('acceptCookies');
    const rejectCookies = document.getElementById('rejectCookies');

    // Show cookie banner if no cookie choice has been saved
    if (!getCookie('foodfusion_cookies_accepted')) {
        setTimeout(() => {
            if (cookieConsent) cookieConsent.classList.add('show');
        }, 1500);
    }

    if (acceptCookies) {
        acceptCookies.addEventListener('click', function () {
            setCookie('foodfusion_cookies_accepted', 'true', 365);
            cookieConsent.classList.remove('show');
        });
    }

    if (rejectCookies) {
        rejectCookies.addEventListener('click', function () {
            setCookie('foodfusion_cookies_accepted', 'false', 365);
            cookieConsent.classList.remove('show');
        });
    }

    // ===== SCROLL TO TOP =====
    const scrollTopBtn = document.querySelector('.scroll-top');

    window.addEventListener('scroll', function () {
        if (scrollTopBtn) {
            if (window.scrollY > 500) {
                scrollTopBtn.classList.add('show');
            } else {
                scrollTopBtn.classList.remove('show');
            }
        }
    });

    if (scrollTopBtn) {
        scrollTopBtn.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // ===== RECIPE FILTERS =====
    const cuisineFilter = document.getElementById('cuisineFilter');
    const categoryFilter = document.getElementById('categoryFilter');
    const dietFilter = document.getElementById('dietFilter');
    const difficultyFilter = document.getElementById('difficultyFilter');

    let allRecipes = [];

    function filterRecipes() {
        const cuisine = cuisineFilter ? cuisineFilter.value : 'all';
        const category = categoryFilter ? categoryFilter.value : 'all';
        const diet = dietFilter ? dietFilter.value : 'all';
        const difficulty = difficultyFilter ? difficultyFilter.value : 'all';

        let filtered = allRecipes;

        // Exclude community cookbook recipes (those without a cuisine assigned)
        filtered = filtered.filter(r => (r.cuisine_name || '').trim() !== '');

        if (cuisine !== 'all') {
            filtered = filtered.filter(r => (r.cuisine_name || '').toLowerCase() === cuisine);
        }
        if (category !== 'all') {
            filtered = filtered.filter(r => (r.category_name || '').toLowerCase() === category);
        }
        if (diet !== 'all') {
            filtered = filtered.filter(r => (r.diet_name || '').toLowerCase() === diet);
        }
        if (difficulty !== 'all') {
            filtered = filtered.filter(r => (r.difficulty_name || '').toLowerCase() === difficulty);
        }

        // When no filters are active, show one recipe per cuisine type
        if (cuisine === 'all' && category === 'all' && diet === 'all' && difficulty === 'all') {
            const seen = new Set();
            filtered = filtered.filter(r => {
                const key = (r.cuisine_name || '').toLowerCase();
                if (seen.has(key)) return false;
                seen.add(key);
                return true;
            });
        }

        const recipeGrid = document.getElementById('recipeGrid');
        if (!recipeGrid) return;

        if (filtered.length === 0) {
            recipeGrid.innerHTML = '<p class="empty-message">No recipes match your filters.</p>';
            return;
        }

        recipeGrid.innerHTML = filtered.map(recipe => buildRecipeCard(recipe)).join('');
    }

    if (cuisineFilter) cuisineFilter.addEventListener('change', filterRecipes);
    if (categoryFilter) categoryFilter.addEventListener('change', filterRecipes);
    if (dietFilter) dietFilter.addEventListener('change', filterRecipes);
    if (difficultyFilter) difficultyFilter.addEventListener('change', filterRecipes);

    // ===== LOAD RECIPES =====
    async function loadRecipes() {
        const recipeGrid = document.getElementById('recipeGrid');
        if (!recipeGrid) return;

        console.log('loadRecipes start', recipeApiUrl);
        recipeGrid.innerHTML = '<p class="loading-message">Loading recipes...</p>';

        try {
            const response = await fetch(recipeApiUrl, { cache: 'no-store', headers: { 'Cache-Control': 'no-cache' } });
            if (!response.ok) {
                throw new Error(`Recipe API request failed with status ${response.status}`);
            }
            const result = await response.json();

            if (!result.success || !Array.isArray(result.recipes)) {
                console.warn('Recipe API returned invalid data', result);
                recipeGrid.innerHTML = '<p class="empty-message">Unable to load recipes right now.</p>';
                return;
            }

            renderRecipes(result.recipes);
        } catch (error) {
            recipeGrid.innerHTML = '<p class="empty-message">Unable to load recipes right now.</p>';
            console.error('Recipe load error:', error);
        }
    }

    function buildRecipeCard(recipe) {
        const cuisine = (recipe.cuisine_name || 'Unknown').toLowerCase();
        const diet = (recipe.diet_name || 'All').toLowerCase();
        const difficulty = (recipe.difficulty_name || 'Easy').toLowerCase();
        const category = (recipe.category_name || '').toLowerCase();
        const summary = recipe.instructions ? recipe.instructions.substring(0, 120).trim() + '...' : '';
        const imageUrl = getRecipeImageUrl(recipe.image);

        return `
            <a class="plates-recipe-card-link" href="${recipeDetailPage}?id=${recipe.recipe_id}">
                <div class="plates-recipe-card" data-cuisine="${cuisine}" data-category="${category}" data-diet="${diet}" data-difficulty="${difficulty}">
                    <div class="plates-recipe-card-image">
                        <img src="${imageUrl}" alt="${recipe.recipe_title}" loading="lazy">
                        <span class="difficulty-badge ${difficulty}">${recipe.difficulty_name || ''}</span>
                    </div>
                    <div class="plates-recipe-card-body">
                        <span class="cuisine">${recipe.cuisine_name || ''}</span>
                        <h3>${recipe.recipe_title || ''}</h3>
                        <p>${summary}</p>
                        <div class="plates-recipe-meta">
                            <span> ${recipe.category_name || ''}</span>
                            <span> ${recipe.diet_name || ''}</span>
                            <span>❤️ ${recipe.like_count || 0}</span>
                            <span>👁️ ${recipe.view_count || 0}</span>
                        </div>
                    </div>
                </div>
            </a>
        `;
    }

    function renderRecipes(recipes) {
        const recipeGrid = document.getElementById('recipeGrid');
        if (!recipeGrid) return;

        if (recipes.length === 0) {
            recipeGrid.innerHTML = '<p class="empty-message">No recipes available yet.</p>';
            return;
        }

        allRecipes = recipes;
        filterRecipes();
    }

    async function sendRecipeAction(action, payload) {
        try {
            const user = JSON.parse(localStorage.getItem('foodfusion_current_user') || 'null');
            const userId = (user && user.id) ? user.id : null;
            const body = { action, ...payload };
            if (userId) body.user_id = userId;
            const response = await fetch(recipeApiUrl, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(body)
            });
            return await response.json();
        } catch (error) {
            console.error('Recipe API action failed:', error);
            return null;
        }
    }

    function getQueryParam(name) {
        const params = new URLSearchParams(window.location.search);
        return params.get(name);
    }

    async function renderRecipeComments(comments = []) {
        const commentsList = document.getElementById('commentsList');
        if (!commentsList) return;

        if (comments.length === 0) {
            commentsList.innerHTML = '<p class="empty-message">No comments yet. Be the first to share your thoughts!</p>';
            return;
        }

        commentsList.innerHTML = comments.map(comment => `
            <div class="recipe-comment-card">
                <p>${escapeHtml(comment.comment)}</p>
                <span class="recipe-comment-date">${new Date(comment.comment_date).toLocaleString('en-US')}</span>
            </div>
        `).join('');
    }

    function renderRecipeDetail(recipe) {
        const detailTitle = document.getElementById('recipeTitle');
        const detailSubtitle = document.getElementById('recipeSubtitle');
        const detailImage = document.getElementById('recipeImage');
        const recipeCuisine = document.getElementById('recipeCuisine');
        const recipeCategory = document.getElementById('recipeCategory');
        const recipeDiet = document.getElementById('recipeDiet');
        const recipeDifficulty = document.getElementById('recipeDifficulty');
        const recipeLikeCount = document.getElementById('recipeLikeCount');
        const recipeViewCount = document.getElementById('recipeViewCount');
        const recipeCommentCount = document.getElementById('recipeCommentCount');
        const recipeIngredients = document.getElementById('recipeIngredients');
        const recipeInstructions = document.getElementById('recipeInstructions');
        const recipeSummary = document.getElementById('recipeSummary');
        const likeButton = document.getElementById('recipeLikeBtn');

        if (detailTitle) detailTitle.textContent = recipe.recipe_title || 'Recipe';
        if (detailSubtitle) detailSubtitle.textContent = `${recipe.cuisine_name || 'Cuisine'} • ${recipe.category_name || 'Category'} • ${recipe.diet_name || 'Diet'} • ${recipe.difficulty_name || 'Difficulty'}`;
        if (detailImage) {
            detailImage.src = recipeAssetBase + (recipe.image || '');
            detailImage.alt = recipe.recipe_title || 'Recipe image';
        }
        if (recipeCuisine) recipeCuisine.textContent = `Cuisine: ${recipe.cuisine_name || 'Unknown'}`;
        if (recipeCategory) recipeCategory.textContent = `Category: ${recipe.category_name || 'Unknown'}`;
        if (recipeDiet) recipeDiet.textContent = `Diet: ${recipe.diet_name || 'Unknown'}`;
        if (recipeDifficulty) recipeDifficulty.textContent = `Difficulty: ${recipe.difficulty_name || 'Unknown'}`;
        if (recipeLikeCount) recipeLikeCount.textContent = `${recipe.like_count || 0} Likes`;
        if (recipeViewCount) recipeViewCount.textContent = `${recipe.view_count || 0} Views`;
        if (recipeCommentCount) recipeCommentCount.textContent = `${recipe.comment_count || 0} Comments`;
        if (recipeIngredients) recipeIngredients.textContent = recipe.ingredients || '';
        if (recipeInstructions) recipeInstructions.textContent = recipe.instructions || '';
        if (recipeSummary) recipeSummary.textContent = recipe.instructions ? recipe.instructions.substring(0, 160).trim() + '...' : '';

        if (likeButton) {
            likeButton.addEventListener('click', async function () {
                const recipeId = getQueryParam('id');
                if (!recipeId) return;
                const result = await sendRecipeAction('like', { recipe_id: parseInt(recipeId, 10) });
                if (result && result.success) {
                    if (recipeLikeCount) recipeLikeCount.textContent = `${result.like_count || recipe.like_count || 0} Likes`;
                }
            });
        }
    }

    async function initRecipeDetailPage() {
        const recipeId = getQueryParam('id');
        const detailMessage = document.getElementById('recipeDetailMessage');

        if (!recipeId) {
            if (detailMessage) detailMessage.textContent = 'Recipe ID is missing.';
            return;
        }

        try {
            const response = await fetch(`${recipeApiUrl}?id=${encodeURIComponent(recipeId)}`, { cache: 'no-store', headers: { 'Cache-Control': 'no-cache' } });
            if (!response.ok) {
                throw new Error(`Recipe detail request failed with status ${response.status}`);
            }
            const result = await response.json();

            if (!result.success || !result.recipe) {
                if (detailMessage) detailMessage.textContent = result.message || 'Recipe not found.';
                return;
            }

            renderRecipeDetail(result.recipe);
            renderRecipeComments(result.comments || []);
            await sendRecipeAction('view', { recipe_id: parseInt(recipeId, 10) });
        } catch (error) {
            if (detailMessage) detailMessage.textContent = 'Unable to load recipe.';
            console.error('Recipe detail error:', error);
        }

        const commentForm = document.getElementById('commentForm');
        if (commentForm) {
            commentForm.addEventListener('submit', async function (e) {
                e.preventDefault();
                const commentText = document.getElementById('commentText').value.trim();
                if (!commentText) {
                    showToast('Please enter a comment before submitting.', 'error');
                    return;
                }

                const result = await sendRecipeAction('comment', {
                    recipe_id: parseInt(recipeId, 10),
                    comment: commentText
                });

                if (!result) return;

                if (result.success) {
                    renderRecipeComments(result.comments || []);
                    const recipeCommentCount = document.getElementById('recipeCommentCount');
                    if (recipeCommentCount) recipeCommentCount.textContent = `${result.comment_count || 0} Comments`;
                    commentForm.reset();
                    showToast('Comment posted successfully.', 'success');
                } else {
                    showToast(result.message || 'Unable to submit comment right now.', 'error');
                }
            });
        }
    }

    loadRecipes();

    if (recipeDetailContainer) {
        initRecipeDetailPage();
    }

    // ===== CONTACT FORM =====
    const contactForm = document.getElementById('contactForm');
    if (contactForm) {
        contactForm.addEventListener('submit', function (e) {
            e.preventDefault();
            const name = document.getElementById('contactName').value.trim();
            const email = document.getElementById('contactEmail').value.trim();
            const subject = document.getElementById('contactSubject').value.trim();
            const message = document.getElementById('contactMessage').value.trim();

            if (!name || !email || !subject || !message) {
                showToast('Please fill in all fields.', 'error');
                return;
            }

            if (!isValidEmail(email)) {
                showToast('Please enter a valid email address.', 'error');
                return;
            }

            fetch(apiUrl, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ action: 'contact', name, email, subject, message })
            })
                .then(response => response.json())
                .then(result => {
                    if (result.success) {
                        showToast(result.message, 'success');
                        contactForm.reset();
                    } else {
                        showToast(result.message || 'Unable to send your message right now.', 'error');
                    }
                })
                .catch(() => {
                    showToast('Unable to reach the server right now.', 'error');
                });
        });
    }

    // ===== COMMUNITY SHARE FORM (database-backed) =====
    const shareForm = document.getElementById('shareForm');
    if (shareForm) {
        // community.html has its own inline handler — skip if present
        // This fallback only runs on pages without the inline script
    }

    // ===== COMMUNITY SEARCH & FILTER (DOM-based fallback) =====
    // community.html uses API-based filtering via its inline script.
    // This DOM-based filter is only a fallback for pages that don't have the inline script.
    const communitySearch = document.getElementById('communitySearch');
    const communityFilter = document.getElementById('communityFilter');
    const hasInlineCommunityScript = document.querySelector('script:not([src])');

    function filterCommunityPosts() {
        const searchTerm = communitySearch ? communitySearch.value.toLowerCase().trim() : '';
        const category = communityFilter ? communityFilter.value : 'all';
        const posts = document.querySelectorAll('#communityPosts .plates-post-card');

        posts.forEach(post => {
            const recipeName = (post.querySelector('h3') ? post.querySelector('h3').textContent : '').toLowerCase();
            const postCategory = post.getAttribute('data-category') || '';
            const postText = post.textContent.toLowerCase();

            const matchesSearch = !searchTerm || recipeName.includes(searchTerm) || postText.includes(searchTerm);
            const matchesCategory = category === 'all' || postCategory === category;

            post.style.display = matchesSearch && matchesCategory ? '' : 'none';
        });
    }

    // Only attach DOM-based filter if there is NO inline community script
    // (community.html has its own API-based filter in the inline script)
    if (communitySearch && !hasInlineCommunityScript) communitySearch.addEventListener('input', filterCommunityPosts);
    if (communityFilter && !hasInlineCommunityScript) communityFilter.addEventListener('change', filterCommunityPosts);

    // Community post actions (like/share) are handled by community.html's inline script

    // ===== SCROLL ANIMATIONS =====
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver(function (entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('fade-in');
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    document.querySelectorAll('.feed-card, .recipe-card, .value-card, .team-card, .resource-card, .edu-card, .post-card').forEach(el => {
        observer.observe(el);
    });

    // ===== UTILITY FUNCTIONS =====
    function isValidEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    }

    function escapeHtml(text) {
        const div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

});

// ===== TOAST NOTIFICATION =====
function showToast(message, type = 'success') {
    // Remove existing toast
    const existing = document.querySelector('.toast');
    if (existing) existing.remove();

    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    toast.innerHTML = `<p>${message}</p>`;
    document.body.appendChild(toast);

    setTimeout(() => toast.classList.add('show'), 100);
    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => toast.remove(), 300);
    }, 4000);
}

// ===== COMMUNITY ACTIONS =====
function likePost(btn) {
    let likes = parseInt(btn.dataset.likes) || 0;
    likes++;
    btn.dataset.likes = likes;
    btn.querySelector('span').textContent = likes;
    btn.style.color = 'var(--primary)';
}

function sharePost(recipeName) {
    if (navigator.share) {
        navigator.share({
            title: recipeName + ' - FoodFusion',
            text: 'Check out this amazing recipe: ' + recipeName,
            url: window.location.href
        });
    } else {
        navigator.clipboard.writeText(window.location.href).then(() => {
            showToast('Recipe link copied to clipboard!', 'success');
        });
    }
}
