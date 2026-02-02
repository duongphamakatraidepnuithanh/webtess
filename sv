<!DOCTYPE html>
<html lang="vi" class="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ thống Xét duyệt Sinh viên 5 Tốt - UED (Sketch Layout Pro)</title>
    
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <script>
        tailwind.config = {
            darkMode: 'class',
            theme: {
                extend: {
                    fontFamily: { sans: ['Plus Jakarta Sans', 'sans-serif'] },
                    colors: {
                        primary: '#2563eb',
                        secondary: '#4f46e5',
                        ued: '#0054a6',
                        success: '#059669'
                    },
                    animation: {
                        'fade-in': 'fadeIn 0.5s ease-out forwards',
                        'fade-out': 'fadeOut 0.5s ease-in forwards',
                        'scale-up': 'scaleUp 0.3s ease-out',
                        'scan': 'scanLine 2.5s infinite ease-in-out',
                        'float': 'float 3s ease-in-out infinite',
                    },
                    keyframes: {
                        fadeIn: { '0%': { opacity: '0', transform: 'translateY(10px)' }, '100%': { opacity: '1', transform: 'translateY(0)' } },
                        fadeOut: { '0%': { opacity: '1', transform: 'translateY(0)' }, '100%': { opacity: '0', transform: 'translateY(-10px)' } },
                        scaleUp: { '0%': { transform: 'scale(0.95)', opacity: '0' }, '100%': { transform: 'scale(1)', opacity: '1' } },
                        scanLine: { '0%': { top: '0%' }, '50%': { top: '100%' }, '100%': { top: '0%' } },
                        float: { '0%, 100%': { transform: 'translateY(0)' }, '50%': { transform: 'translateY(-10px)' } }
                    }
                }
            }
        }
    </script>

    <style>
        ::-webkit-scrollbar { width: 5px; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }
        .glass-panel {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(226, 232, 240, 0.8);
        }
        .dark .glass-panel { background: rgba(15, 23, 42, 0.9); border: 1px solid rgba(51, 65, 85, 0.5); }
        .tab-content { display: none; }
        .tab-content.active { display: block; animation: fadeIn 0.4s ease-out; }
        #main-app.active-app { display: flex !important; opacity: 1 !important; }
        .scan-line {
            height: 4px;
            background: #ef4444;
            box-shadow: 0 0 15px rgba(239, 68, 68, 0.8);
            position: absolute; width: 100%; z-index: 20;
        }
        canvas#hidden-canvas { display: none; }
        .nav-btn-active { @apply text-blue-600 border-b-2 border-blue-600 font-extrabold; }
    </style>
</head>
<body class="bg-slate-50 text-slate-900 transition-colors duration-500 min-h-screen dark:bg-[#020617] dark:text-slate-100 font-sans">

    <canvas id="hidden-canvas"></canvas>

    <!-- AUTHENTICATION SCREEN -->
    <div id="auth-screen" class="fixed inset-0 z-[100] flex items-center justify-center p-4 bg-white dark:bg-slate-950 transition-all duration-500">
        <div class="absolute inset-0 bg-[radial-gradient(circle_at_top_right,_var(--tw-gradient-stops))] from-blue-100 via-transparent to-transparent opacity-50"></div>
        <div class="relative w-full max-w-md p-8 rounded-[2.5rem] shadow-2xl bg-white dark:bg-slate-900 border border-slate-100 dark:border-slate-800 animate-scale-up">
            <div class="text-center mb-8">
                <img src="https://upload.wikimedia.org/wikipedia/vi/thumb/2/28/Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg/1200px-Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg.png" 
                     alt="Logo" class="w-16 h-16 mx-auto mb-4 bg-white p-1 rounded-2xl shadow-sm text-slate-800">
                <h1 class="text-2xl font-extrabold tracking-tight text-slate-800 dark:text-white uppercase leading-none">UED <span class="text-blue-600">PRO-SCAN</span></h1>
                <p class="text-xs font-medium text-slate-500 mt-2">Định danh Email @ued.udn.vn</p>
            </div>

            <div class="flex p-1 bg-slate-100 dark:bg-slate-800 rounded-2xl mb-8 border dark:border-slate-800">
                <button onclick="switchAuthTab('login')" id="btn-auth-login" class="flex-1 py-2.5 rounded-xl font-bold text-sm transition-all bg-white text-blue-600 shadow-sm">Đăng nhập</button>
                <button onclick="switchAuthTab('register')" id="btn-auth-register" class="flex-1 py-2.5 rounded-xl font-bold text-sm transition-all text-slate-500">Đăng ký</button>
            </div>

            <!-- Login Form -->
            <form id="login-form" onsubmit="handleLogin(event)" class="space-y-4">
                <input type="email" id="login-email" required class="w-full px-5 py-4 rounded-2xl bg-slate-50 dark:bg-slate-800 border-2 border-transparent focus:border-blue-500 focus:bg-white transition-all outline-none text-sm font-semibold text-slate-800 dark:text-white" placeholder="admin@ued.udn.vn">
                <input type="password" id="login-password" required class="w-full px-5 py-4 rounded-2xl bg-slate-50 dark:bg-slate-800 border-2 border-transparent focus:border-blue-500 focus:bg-white transition-all outline-none text-sm font-semibold text-slate-800 dark:text-white" placeholder="Mật khẩu">
                <button type="submit" class="w-full py-4 bg-blue-600 hover:bg-blue-700 text-white font-black rounded-2xl shadow-lg transition-all active:scale-95 flex items-center justify-center uppercase tracking-widest text-xs">
                    Đăng nhập <i data-lucide="arrow-right" class="w-4 h-4 ml-2"></i>
                </button>
            </form>

            <!-- Register Form -->
            <form id="register-form" onsubmit="handleRegister(event)" class="space-y-4 hidden text-slate-800 dark:text-white">
                <input type="text" id="reg-fullname" required class="w-full px-5 py-4 rounded-2xl bg-slate-50 dark:bg-slate-800 border-2 border-transparent focus:border-blue-500 transition-all outline-none text-sm font-semibold" placeholder="Họ và tên">
                <input type="email" id="reg-email" required class="w-full px-5 py-4 rounded-2xl bg-slate-50 dark:bg-slate-800 border-2 border-transparent focus:border-blue-500 transition-all outline-none text-sm font-semibold" placeholder="Email @ued.udn.vn">
                <input type="password" id="reg-password" required class="w-full px-5 py-4 rounded-2xl bg-slate-50 dark:bg-slate-800 border-2 border-transparent focus:border-blue-500 transition-all outline-none text-sm font-semibold" placeholder="Tạo mật khẩu">
                <button type="submit" class="w-full py-4 bg-emerald-600 hover:bg-emerald-700 text-white font-black rounded-2xl shadow-lg transition-all active:scale-95 flex items-center justify-center uppercase tracking-widest text-xs text-white">
                    Đăng ký tài khoản <i data-lucide="user-plus" class="w-4 h-4 ml-2"></i>
                </button>
            </form>
        </div>
    </div>

    <!-- MAIN APP INTERFACE -->
    <div id="main-app" class="hidden flex-col fixed inset-0 z-50 transition-all duration-700 opacity-0 bg-slate-50 dark:bg-[#020617] overflow-hidden">
        
        <!-- NAVBAR THEO PHÁC THẢO (Logo | KO | HS | MC | HD | RANK) -->
        <nav class="sticky top-0 w-full z-40 bg-white dark:bg-slate-900 border-b border-slate-200 dark:border-slate-800">
            <div class="container mx-auto px-6 h-16 flex items-center justify-between text-slate-800 dark:text-white">
                <div class="flex items-center space-x-12">
                    <!-- Logo click to Home (KO tab) -->
                    <div class="cursor-pointer" onclick="switchTab('assessment')">
                        <img src="https://upload.wikimedia.org/wikipedia/vi/thumb/2/28/Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg/1200px-Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg.png" 
                             alt="Logo" class="w-9 h-9">
                    </div>
                    
                    <div class="flex items-center space-x-8">
                        <button onclick="switchTab('assessment')" class="nav-btn active text-[11px] font-black uppercase tracking-widest transition-all pb-1 border-b-2 border-transparent hover:text-blue-600" data-tab="assessment">KO (Kho)</button>
                        <button onclick="switchTab('profile')" class="nav-btn text-[11px] font-black uppercase tracking-widest transition-all pb-1 border-b-2 border-transparent hover:text-blue-600 text-slate-400" data-tab="profile">HS (Hồ sơ)</button>
                        <button onclick="switchTab('evidence')" class="nav-btn text-[11px] font-black uppercase tracking-widest transition-all pb-1 border-b-2 border-transparent hover:text-blue-600 text-slate-400" data-tab="evidence">MC (Minh chứng)</button>
                        <button onclick="switchTab('guide')" class="nav-btn text-[11px] font-black uppercase tracking-widest transition-all pb-1 border-b-2 border-transparent hover:text-blue-600 text-slate-400" data-tab="guide">HD (Hướng dẫn)</button>
                        <button onclick="switchTab('ranking')" class="nav-btn text-[11px] font-black uppercase tracking-widest transition-all pb-1 border-b-2 border-transparent hover:text-blue-600 text-slate-400" data-tab="ranking">RANK</button>
                    </div>
                </div>

                <div class="flex items-center gap-4">
                    <span class="text-[10px] font-black uppercase tracking-tighter text-blue-600 hidden sm:block italic" id="nav-user-name">...</span>
                    <button onclick="handleLogout()" class="p-2 text-rose-500 hover:bg-rose-50 rounded-xl transition-all"><i data-lucide="log-out" class="w-4 h-4"></i></button>
                </div>
            </div>
        </nav>

        <main class="container mx-auto px-6 py-8 max-w-6xl flex-1 overflow-y-auto custom-scrollbar text-slate-800 dark:text-white">
            
            <!-- TRANG CHỦ / KO (Theo phác thảo) -->
            <div id="tab-assessment" class="tab-content active space-y-12">
                <!-- LOGO TRUNG TÂM -->
                <div class="text-center py-6 space-y-6">
                    <img src="https://upload.wikimedia.org/wikipedia/vi/thumb/2/28/Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg/1200px-Logo_Tr%C6%B0%E1%BB%9Dng_%C4%90%E1%BA%A1h%E1%BB%8Dc_S%C6%B0_ph%E1%BA%A1m%2C_%C4%90%E1%BA%A1i_h%E1%BB%8Dc_%C4%90%C3%A0_N%E1%BA%B5ng.svg.png" 
                         class="w-32 h-32 mx-auto drop-shadow-2xl animate-float">
                    <h2 class="text-3xl font-black uppercase italic tracking-tighter text-slate-800 dark:text-white leading-none">Slogan: Tiên phong - Bản sắc - Sáng tạo</h2>
                </div>

                <!-- TIẾN TRÌNH XD -->
                <div class="bg-white dark:bg-slate-900 p-10 rounded-[3rem] shadow-xl border border-slate-100 dark:border-slate-800 relative">
                    <div class="flex items-center justify-between mb-12">
                        <h3 class="text-lg font-black uppercase tracking-widest text-ued dark:text-white italic flex items-center gap-3">
                            <i data-lucide="git-branch" class="w-5 h-5"></i> Tiến trình XD
                        </h3>
                        <div class="text-5xl font-black italic text-blue-600 tracking-tighter" id="progress-val">0%</div>
                    </div>
                    
                    <div class="relative flex items-center justify-between max-w-2xl mx-auto">
                        <div class="absolute h-1 w-full bg-slate-100 dark:bg-slate-800 z-0"></div>
                        <div id="roadmap-progress" class="absolute h-1 bg-blue-500 z-1 transition-all duration-[1500ms]" style="width: 0%"></div>
                        
                        <div class="relative z-10 flex flex-col items-center gap-4">
                            <div id="step-1" class="w-16 h-16 rounded-[1.5rem] bg-white dark:bg-slate-800 border-4 border-slate-100 flex items-center justify-center shadow-lg transition-all duration-700 text-slate-300">
                                <i data-lucide="user-check" class="w-7 h-7"></i>
                            </div>
                            <span class="text-[9px] font-black uppercase text-slate-400">Đúng đối tượng</span>
                        </div>
                        <div class="relative z-10 flex flex-col items-center gap-4">
                            <div id="step-2" class="w-16 h-16 rounded-[1.5rem] bg-white dark:bg-slate-800 border-4 border-slate-100 flex items-center justify-center shadow-lg transition-all duration-700 text-slate-300">
                                <i data-lucide="file-text" class="w-7 h-7"></i>
                            </div>
                            <span class="text-[9px] font-black uppercase text-slate-400">Tên SV - Thông tin</span>
                        </div>
                        <div class="relative z-10 flex flex-col items-center gap-4">
                            <div id="step-3" class="w-16 h-16 rounded-[1.5rem] bg-white dark:bg-slate-800 border-4 border-slate-100 flex items-center justify-center shadow-lg transition-all duration-700 text-slate-300">
                                <i data-lucide="award" class="w-7 h-7"></i>
                            </div>
                            <span class="text-[9px] font-black uppercase text-slate-400 italic">Xong (Đạt ĐK A)</span>
                        </div>
                    </div>
                </div>

                <!-- 5 TIÊU CHÍ (Khai báo & MC) -->
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                    <!-- Item 1 -->
                    <div class="glass-panel p-8 rounded-[3rem] border-t-8 border-t-rose-500 hover:shadow-2xl transition-all group flex flex-col text-slate-800 dark:text-white">
                        <div class="flex justify-between items-start mb-8">
                            <h4 class="font-black text-sm uppercase text-rose-600 italic">1. Đạo đức tốt</h4>
                            <span id="badge-ethics" class="text-[9px] font-black px-4 py-1.5 bg-slate-50 dark:bg-slate-800 text-slate-400 rounded-full border border-slate-100 uppercase tracking-widest">Chưa đạt</span>
                        </div>
                        <div class="space-y-6 mt-auto">
                            <div class="bg-slate-50 dark:bg-slate-950 p-4 rounded-2xl flex items-center justify-between shadow-inner">
                                <span class="text-[10px] font-bold opacity-60 uppercase">ĐRL</span>
                                <input type="number" id="val_ethics" onchange="updateUI()" class="w-16 bg-transparent text-right font-black text-blue-600 border-none outline-none text-xl" value="80">
                            </div>
                            <div class="upload-area" data-id="ethics"></div>
                        </div>
                    </div>

                    <!-- Item 2 -->
                    <div class="glass-panel p-8 rounded-[3rem] border-t-8 border-t-blue-600 hover:shadow-2xl transition-all flex flex-col text-slate-800 dark:text-white">
                        <div class="flex justify-between items-start mb-8">
                            <h4 class="font-black text-sm uppercase text-blue-600 italic">2. Học tập tốt</h4>
                            <span id="badge-study" class="text-[9px] font-black px-4 py-1.5 bg-slate-50 dark:bg-slate-800 text-slate-400 rounded-full border border-slate-100 uppercase tracking-widest">Chưa đạt</span>
                        </div>
                        <div class="space-y-6 mt-auto">
                            <div class="bg-slate-50 dark:bg-slate-950 p-4 rounded-2xl flex items-center justify-between shadow-inner">
                                <span class="text-[10px] font-bold opacity-60 uppercase tracking-tighter">GPA (Hệ 4)</span>
                                <input type="number" step="0.1" id="val_study" onchange="updateUI()" class="w-16 bg-transparent text-right font-black text-blue-600 border-none outline-none text-xl" value="3.2">
                            </div>
                            <div class="upload-area" data-id="study"></div>
                        </div>
                    </div>

                    <!-- Item 3 -->
                    <div class="glass-panel p-8 rounded-[3rem] border-t-8 border-t-emerald-500 hover:shadow-2xl transition-all flex flex-col text-slate-800 dark:text-white">
                        <div class="flex justify-between items-start mb-8">
                            <h4 class="font-black text-sm uppercase text-emerald-600 italic">3. Thể lực tốt</h4>
                            <span id="badge-fitness" class="text-[9px] font-black px-4 py-1.5 bg-slate-50 dark:bg-slate-800 text-slate-400 rounded-full border border-slate-100 uppercase tracking-widest">Chưa đạt</span>
                        </div>
                        <div class="space-y-6 mt-auto text-slate-800 dark:text-white">
                            <label class="flex items-center justify-between bg-slate-50 dark:bg-slate-950 p-5 rounded-2xl cursor-pointer shadow-inner">
                                <span class="text-[10px] font-black opacity-60 uppercase">Đạt SV Khỏe</span>
                                <input type="checkbox" id="val_fitness" onchange="updateUI()" class="w-6 h-6 rounded-lg accent-emerald-500">
                            </label>
                            <div class="upload-area" data-id="fitness"></div>
                        </div>
                    </div>

                    <!-- Item 4 -->
                    <div class="glass-panel p-8 rounded-[3rem] border-t-8 border-t-orange-500 hover:shadow-2xl transition-all flex flex-col text-slate-800 dark:text-white">
                        <div class="flex justify-between items-start mb-8">
                            <h4 class="font-black text-sm uppercase text-orange-600 italic">4. Tình nguyện</h4>
                            <span id="badge-volunteer" class="text-[9px] font-black px-4 py-1.5 bg-slate-50 dark:bg-slate-800 text-slate-400 rounded-full border border-slate-100 uppercase tracking-widest">Chưa đạt</span>
                        </div>
                        <div class="space-y-6 mt-auto">
                            <label class="flex items-center justify-between bg-slate-50 dark:bg-slate-950 p-5 rounded-2xl cursor-pointer shadow-inner">
                                <span class="text-[10px] font-black opacity-60 uppercase text-slate-800 dark:text-white">Chiến dịch hè/XNT</span>
                                <input type="checkbox" id="val_volunteer" onchange="updateUI()" class="w-6 h-6 rounded-lg accent-orange-500">
                            </label>
                            <div class="upload-area" data-id="volunteer"></div>
                        </div>
                    </div>

                    <!-- Item 5 -->
                    <div class="glass-panel p-8 rounded-[3rem] border-t-8 border-t-indigo-600 hover:shadow-2xl transition-all flex flex-col text-slate-800 dark:text-white">
                        <div class="flex justify-between items-start mb-8">
                            <h4 class="font-black text-sm uppercase text-indigo-600 italic">5. Hội nhập</h4>
                            <span id="badge-integration" class="text-[9px] font-black px-4 py-1.5 bg-slate-50 dark:bg-slate-800 text-slate-400 rounded-full border border-slate-100 uppercase tracking-widest">Chưa đạt</span>
                        </div>
                        <div class="space-y-6 mt-auto">
                            <label class="flex items-center justify-between bg-slate-50 dark:bg-slate-950 p-5 rounded-2xl cursor-pointer shadow-inner text-slate-800 dark:text-white">
                                <span class="text-[10px] font-black opacity-60 uppercase">Giao lưu quốc tế</span>
                                <input type="checkbox" id="val_integration" onchange="updateUI()" class="w-6 h-6 rounded-lg accent-indigo-500 text-slate-800 dark:text-white">
                            </label>
                            <div class="upload-area" data-id="integration"></div>
                        </div>
                    </div>
                </div>

                <div class="flex justify-center pb-24">
                    <button onclick="checkFinal()" class="px-16 py-7 bg-ued text-white font-black rounded-full shadow-2xl hover:scale-105 active:scale-95 transition-all uppercase tracking-widest text-[11px] italic border-4 border-white/20">Xác thực hồ sơ và hoàn tất xét duyệt</button>
                </div>
            </div>

            <!-- RANKING TAB -->
            <div id="tab-ranking" class="tab-content text-center animate-fade-in text-slate-800 dark:text-white">
                <div class="max-w-3xl mx-auto glass-panel p-16 rounded-[4rem] shadow-xl text-slate-800 dark:text-white">
                    <h2 class="text-4xl font-black uppercase text-ued dark:text-white mb-12 italic tracking-tighter underline underline-offset-8 decoration-blue-200">=> Bảng vàng danh dự</h2>
                    <div id="rank-list" class="space-y-4 text-left"></div>
                </div>
            </div>

            <!-- PROFILE TAB (HS) -->
            <div id="tab-profile" class="tab-content max-w-4xl mx-auto animate-fade-in">
                <div class="glass-panel p-16 rounded-[4rem] shadow-xl border border-slate-100 dark:border-slate-800">
                    <h2 class="text-3xl font-black mb-10 uppercase tracking-widest border-b pb-4 text-ued italic leading-none">Hồ sơ sinh viên</h2>
                    <div class="grid md:grid-cols-2 gap-8 text-slate-800 dark:text-white" id="profile-form"></div>
                </div>
            </div>

            <!-- EVIDENCE TAB (MC) -->
            <div id="tab-evidence" class="tab-content max-w-4xl mx-auto animate-fade-in text-slate-800 dark:text-white">
                <div class="glass-panel p-16 rounded-[4rem] shadow-xl border border-slate-100 dark:border-slate-800 text-slate-800 dark:text-white">
                    <h2 class="text-3xl font-black mb-10 uppercase tracking-widest border-b pb-4 text-ued italic leading-none">Minh chứng (MC)</h2>
                    <div id="evidence-center" class="grid grid-cols-1 md:grid-cols-2 gap-6"></div>
                </div>
            </div>

            <!-- GUIDE TAB (HD) -->
            <div id="tab-guide" class="tab-content max-w-4xl mx-auto animate-fade-in">
                <div class="glass-panel p-16 rounded-[4rem] shadow-xl border border-slate-100 dark:border-slate-800 text-slate-800 dark:text-white">
                    <h2 class="text-3xl font-black mb-8 uppercase tracking-widest border-b pb-4 text-orange-500 italic leading-none">Hướng dẫn (HD)</h2>
                    <div class="space-y-6 text-sm font-medium leading-relaxed text-slate-600 dark:text-slate-400 text-slate-800 dark:text-white">
                        <p class="flex gap-4"><b>01.</b> <span>Điền các chỉ số rèn luyện thực tế tại tab <b>Kho (KO)</b>.</span></p>
                        <p class="flex gap-4"><b>02.</b> <span>Bấm nút nộp minh chứng cho từng tiêu chí và chờ hệ thống AI quét mộc đỏ xác thực.</span></p>
                        <p class="flex gap-4"><b>03.</b> <span>Khi cả 5 tiêu chí đều đạt trạng thái <b>Xác minh</b>, nhấn nút nộp hồ sơ ở cuối trang để hoàn tất ĐK A.</span></p>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <!-- MỘC ĐỎ SUCCESS OVERLAY (Theo image_e2135d.png) -->
    <div id="success-overlay" class="fixed inset-0 z-[300] flex items-center justify-center pointer-events-none opacity-0 transition-all duration-500 translate-y-4">
        <div class="bg-white dark:bg-slate-900 px-10 py-6 rounded-full shadow-[0_32px_64px_-16px_rgba(0,0,0,0.3)] border-2 border-blue-100 dark:border-blue-800 flex items-center gap-6">
            <div class="w-12 h-12 rounded-full bg-blue-50 dark:bg-blue-900/30 flex items-center justify-center text-blue-600">
                <i data-lucide="info" class="w-6 h-6"></i>
            </div>
            <span class="text-lg font-black text-blue-600 italic tracking-tight uppercase">XÁC THỰC ĐỊNH DANH THÀNH CÔNG!</span>
        </div>
    </div>

    <!-- OTTER AI MASCOT -->
    <div id="mascot-container" class="fixed z-[200] cursor-pointer transition-transform duration-300 group" style="bottom: 30px; right: 30px;">
        <div class="absolute -top-16 left-1/2 -translate-x-1/2 bg-white dark:bg-slate-800 p-4 rounded-[1.5rem] rounded-bl-none shadow-2xl border dark:border-slate-700 w-44 opacity-0 group-hover:opacity-100 transition-all pointer-events-none">
            <p class="text-[10px] font-black uppercase text-slate-400 mb-1 tracking-widest text-center">Rái Cá UED</p>
            <p class="text-xs font-bold text-slate-700 dark:text-slate-200 text-center">Chat với tớ nhé! 🦦</p>
        </div>
        
        <div id="chat-window" class="hidden absolute bottom-24 right-0 w-[350px] glass-panel rounded-[2.5rem] shadow-2xl overflow-hidden border dark:border-slate-800 animate-scale-up">
            <div class="bg-ued p-6 text-white flex items-center justify-between">
                <div class="flex items-center gap-3">
                    <i data-lucide="sparkles" class="w-5 h-5 text-white/80"></i>
                    <span class="text-xs font-black uppercase tracking-tight">Trợ lý AI Rái Cá</span>
                </div>
                <button onclick="toggleChat()"><i data-lucide="x" class="w-5 h-5"></i></button>
            </div>
            <div id="chat-messages" class="h-80 p-6 overflow-y-auto custom-scrollbar space-y-4 text-xs font-bold leading-relaxed bg-slate-50 dark:bg-slate-900 text-slate-800 dark:text-white">
                <div class="bg-white dark:bg-slate-800 p-4 rounded-3xl rounded-tl-none shadow-sm">Chào bạn! Tớ là Rái Cá, tớ có thể giúp gì cho hồ sơ 5 Tốt của bạn? 🦦</div>
            </div>
            <div class="p-4 flex gap-2 border-t dark:border-slate-800 bg-white dark:bg-slate-900">
                <input type="text" id="chat-input" placeholder="Hỏi Rái Cá..." class="flex-1 bg-slate-100 dark:bg-slate-800 p-4 rounded-2xl outline-none text-xs font-bold border-2 border-transparent focus:border-blue-500 transition-all text-slate-800 dark:text-white">
                <button onclick="sendMessage()" class="p-4 bg-ued text-white rounded-2xl shadow-lg hover:scale-105 active:scale-95 transition-all"><i data-lucide="send" class="w-5 h-5"></i></button>
            </div>
        </div>

        <div class="w-20 h-20 bg-ued text-white rounded-[2rem] shadow-2xl flex items-center justify-center hover:scale-110 active:scale-95 transition-all animate-float overflow-hidden" onclick="toggleChat()">
            <svg viewBox="0 0 200 200" class="w-12 h-12">
                <path d="M60 180 Q 50 100 100 60 Q 150 100 140 180 Z" fill="#92400E" stroke="#78350F" stroke-width="3" />
                <path d="M80 180 Q 75 120 100 100 Q 125 120 120 180 Z" fill="#FDE68A" />
                <ellipse cx="100" cy="70" rx="45" ry="35" fill="#B45309" stroke="#78350F" stroke-width="3" />
                <circle cx="85" cy="70" r="5" fill="#1E293B" /><circle cx="115" cy="70" r="5" fill="#1E293B" />
                <ellipse cx="100" cy="80" rx="8" ry="5" fill="#451A03" />
            </svg>
        </div>
    </div>

    <!-- MODAL: SECURE SCANNER -->
    <div id="upload-modal" class="fixed inset-0 z-[150] flex items-center justify-center p-4 bg-slate-950/95 backdrop-blur-3xl hidden">
        <div class="w-full max-w-sm rounded-[3.5rem] glass-panel shadow-2xl overflow-hidden animate-scale-up border border-white/10">
            <div class="p-8 border-b dark:border-slate-800 flex justify-between items-center bg-slate-50 dark:bg-slate-950 text-slate-800 dark:text-white">
                <h3 class="text-lg font-black uppercase text-blue-600 italic tracking-tighter underline underline-offset-8 decoration-blue-200">Secure Scan v4.0</h3>
                <button onclick="closeModal('upload-modal')"><i data-lucide="x" class="w-5 h-5 text-slate-400"></i></button>
            </div>
            <div class="p-8 space-y-6 text-center text-slate-800 dark:text-white">
                <div class="relative w-full aspect-square rounded-3xl bg-slate-100 dark:bg-slate-950 overflow-hidden border-2 border-slate-200 dark:border-slate-800 shadow-inner">
                    <div id="scan-container" class="absolute inset-0 flex flex-col items-center justify-center transition-opacity duration-300">
                        <div class="p-6 bg-white dark:bg-slate-800 rounded-full mb-4 shadow-sm text-blue-500 animate-bounce-subtle"><i data-lucide="camera" class="w-10 h-10 text-slate-800"></i></div>
                        <p class="text-[9px] font-black uppercase text-slate-400 tracking-widest px-6">Tải ảnh minh chứng mộc đỏ</p>
                        <input type="file" id="smart-file-input" class="absolute inset-0 opacity-0 cursor-pointer z-30" onchange="handleSmartFileSelect(this)">
                    </div>
                    <img id="scan-preview" class="absolute inset-0 w-full h-full object-cover hidden z-10 opacity-70 grayscale">
                    <div id="scan-animation" class="hidden absolute top-0 left-0 w-full h-full pointer-events-none z-20">
                        <div class="scan-line animate-scan"></div>
                        <div class="absolute inset-0 bg-blue-600/10 animate-pulse"></div>
                    </div>
                    <div id="scan-result-badge" class="hidden absolute top-4 left-1/2 -translate-x-1/2 z-30 px-8 py-2 bg-emerald-600 text-white rounded-full text-[9px] font-black uppercase tracking-widest shadow-xl animate-bounce">Mộc đỏ hợp lệ</div>
                    <div id="scan-error-badge" class="hidden absolute top-4 left-1/2 -translate-x-1/2 z-30 px-8 py-2 bg-rose-600 text-white rounded-full text-[9px] font-black uppercase tracking-widest shadow-xl animate-bounce">Thiếu sắc đỏ con dấu</div>
                </div>
            </div>
            <div class="p-6 bg-slate-50 dark:bg-slate-950 flex gap-3">
                <button onclick="closeModal('upload-modal')" class="flex-1 py-4 font-black text-slate-400 uppercase text-[9px] text-slate-800 dark:text-white">Hủy</button>
                <button onclick="saveSmartUpload()" id="smart-save-btn" disabled class="flex-[2] py-4 rounded-2xl bg-blue-600 text-white font-black uppercase text-[10px] tracking-widest shadow-lg disabled:opacity-20 transition-all">Lưu xác thực</button>
            </div>
        </div>
    </div>

    <!-- RESULT MODAL -->
    <div id="result-modal" class="fixed inset-0 z-[200] flex items-center justify-center p-4 bg-slate-950/95 backdrop-blur-md hidden text-slate-800 dark:text-white">
        <div class="w-full max-w-md rounded-[3rem] p-10 bg-white dark:bg-slate-900 text-center shadow-2xl border dark:border-slate-800 animate-scale-up">
            <div id="result-icon-container" class="inline-flex p-10 rounded-full mb-8 shadow-xl"></div>
            <h3 id="result-message" class="text-3xl font-black mb-10 uppercase italic text-ued dark:text-white tracking-tighter leading-tight"></h3>
            <button onclick="closeModal('result-modal')" class="w-full py-6 bg-ued text-white rounded-2xl font-black uppercase tracking-widest text-xs shadow-lg">Xác nhận</button>
        </div>
    </div>

    <!-- TOAST -->
    <div id="toast" class="fixed top-8 left-1/2 -translate-x-1/2 z-[500] bg-white dark:bg-slate-900 px-8 py-4 rounded-2xl shadow-2xl border-2 border-slate-100 dark:border-slate-800 opacity-0 translate-y-[-20px] pointer-events-none transition-all duration-500 text-slate-800 dark:text-white">
        <p class="text-[10px] font-black flex items-center gap-4 text-blue-600 uppercase italic tracking-widest"><i data-lucide="info" class="w-5 h-5 text-blue-500"></i> <span id="toast-msg">Thông báo</span></p>
    </div>

    <script>
        const USER_DB_KEY = 'ued_db_secure_v7_final_sketch_fix_v2';
        const SESSION_KEY = 'ued_session_v7_final_sketch_fix_v2';

        const state = {
            db: [],
            currentUser: null,
            formData: { ethics_val: 80, study_val: 3.2, fitness_check: false, volunteer_check: false, integration_check: false },
            uploadedFiles: [],
            userProfile: {}
        };

        // --- AUTH & LOGIN ---
        function switchAuthTab(tab) {
            const loginBtn = document.getElementById('btn-auth-login');
            const regBtn = document.getElementById('btn-auth-register');
            if(tab === 'login') {
                document.getElementById('login-form').classList.remove('hidden'); document.getElementById('register-form').classList.add('hidden');
                loginBtn.className = "flex-1 py-2.5 rounded-xl font-bold text-sm transition-all bg-white text-blue-600 shadow-sm";
                regBtn.className = "flex-1 py-2.5 rounded-xl font-bold text-sm transition-all text-slate-500";
            } else {
                document.getElementById('login-form').classList.add('hidden'); document.getElementById('register-form').classList.remove('hidden');
                regBtn.className = "flex-1 py-2.5 rounded-xl font-bold text-sm transition-all bg-white text-blue-600 shadow-sm";
                loginBtn.className = "flex-1 py-2.5 rounded-xl font-bold text-sm transition-all text-slate-500";
            }
        }

        function handleRegister(e) {
            e.preventDefault();
            const fullName = document.getElementById('reg-fullname').value.trim();
            const email = document.getElementById('reg-email').value.trim();
            const password = btoa(document.getElementById('reg-password').value);
            if(!email.endsWith('@ued.udn.vn')) return showToast("Sử dụng email @ued.udn.vn");
            if(state.db.some(u => u.username === email)) return showToast("Email đã tồn tại!");
            
            const newUser = { username: email, fullname: fullName, password, data: { formData: {...state.formData}, uploadedFiles: [], userProfile: { fullName, email } } };
            state.db.push(newUser); 
            localStorage.setItem(USER_DB_KEY, JSON.stringify(state.db));
            
            showToast("Đăng ký thành công!"); 
            setTimeout(() => switchAuthTab('login'), 2500);
        }

        function handleLogin(e) {
            e.preventDefault();
            const email = document.getElementById('login-email').value.trim();
            const pass = btoa(document.getElementById('login-password').value);
            const found = state.db.find(u => u.username === email && u.password === pass);
            if(found) { 
                state.currentUser = email; 
                localStorage.setItem(SESSION_KEY, email); 
                enterApp(found); 
            } else showToast("Sai định danh hoặc mật khẩu!");
        }

        function enterApp(userObj) {
            state.formData = userObj.data.formData; state.uploadedFiles = userObj.data.uploadedFiles; state.userProfile = userObj.data.userProfile;
            const navName = document.getElementById('nav-user-name');
            if(navName) navName.textContent = state.userProfile.fullName;
            
            // --- SHOW SUCCESS OVERLAY FOR 2 SECONDS (Theo yêu cầu) ---
            const overlay = document.getElementById('success-overlay');
            overlay.classList.remove('opacity-0', 'translate-y-4');
            overlay.classList.add('opacity-100', 'translate-y-0');
            
            setTimeout(() => {
                overlay.classList.add('opacity-0', 'translate-y-[-20px]');
                setTimeout(() => {
                    overlay.classList.remove('opacity-100', 'translate-y-0');
                    overlay.classList.add('translate-y-4'); // Reset position
                }, 500);
            }, 2000);

            document.getElementById('auth-screen').classList.add('opacity-0', 'pointer-events-none');
            const mainApp = document.getElementById('main-app');
            mainApp.classList.remove('hidden');
            setTimeout(() => { 
                mainApp.classList.add('active-app'); 
                updateUI(); 
                renderProfileForm(); 
            }, 100);
        }

        function handleLogout() { localStorage.removeItem(SESSION_KEY); location.reload(); }

        // --- DASHBOARD LOGIC ---
        function updateUI() {
            // Sync values from UI elements if they exist
            const eVal = document.getElementById('val_ethics');
            const sVal = document.getElementById('val_study');
            const fCheck = document.getElementById('val_fitness');
            const vCheck = document.getElementById('val_volunteer');
            const iCheck = document.getElementById('val_integration');

            if(eVal) state.formData.ethics_val = eVal.value;
            if(sVal) state.formData.study_val = sVal.value;
            if(fCheck) state.formData.fitness_check = fCheck.checked;
            if(vCheck) state.formData.volunteer_check = vCheck.checked;
            if(iCheck) state.formData.integration_check = iCheck.checked;

            const stats = calculateProgress();
            const progVal = document.getElementById('progress-val');
            const roadmapProg = document.getElementById('roadmap-progress');
            if(progVal) progVal.textContent = Math.round(stats.percent) + '%';
            if(roadmapProg) roadmapProg.style.width = stats.percent + '%';
            
            // Roadmap steps highlighting
            const s1 = document.getElementById('step-1');
            const s2 = document.getElementById('step-2');
            const s3 = document.getElementById('step-3');
            if(s1) s1.className = `w-16 h-16 rounded-[1.5rem] flex items-center justify-center shadow-lg transition-all duration-700 ${stats.percent > 0 ? 'bg-blue-600 text-white border-blue-400 rotate-12 scale-110' : 'bg-white dark:bg-slate-800 border-slate-100 text-slate-300'}`;
            if(s2) s2.className = `w-16 h-16 rounded-[1.5rem] flex items-center justify-center shadow-lg transition-all duration-700 ${stats.percent > 50 ? 'bg-blue-600 text-white border-blue-400 -rotate-12 scale-110' : 'bg-white dark:bg-slate-800 border-slate-100 text-slate-300'}`;
            if(s3) s3.className = `w-16 h-16 rounded-[1.5rem] flex items-center justify-center shadow-lg transition-all duration-700 ${stats.percent === 100 ? 'bg-emerald-600 text-white border-emerald-400 scale-125' : 'bg-white dark:bg-slate-800 border-slate-100 text-slate-300'}`;

            // Sync badges
            const merits = ['ethics', 'study', 'fitness', 'volunteer', 'integration'];
            merits.forEach(key => {
                const b = document.getElementById(`badge-${key}`);
                if(b) {
                    const achieved = stats.s[key];
                    b.textContent = achieved ? "XÁC MINH" : "CHƯA ĐẠT";
                    b.className = `text-[8px] font-black px-4 py-1.5 rounded-full border uppercase italic tracking-widest ${achieved ? 'bg-emerald-500/10 text-emerald-500 border-emerald-500/20 shadow-sm opacity-100' : 'text-slate-400 border-slate-200 opacity-50'}`;
                }
            });

            renderUploadButtons();
            saveToDb();
            try { lucide.createIcons(); } catch(e) {}
        }

        function calculateProgress() {
            let passedCount = 0;
            const s = { ethics: false, study: false, fitness: false, volunteer: false, integration: false };
            const hasFile = (cid) => state.uploadedFiles.some(f => f.criteriaId === cid && f.hasStamp);

            if (parseFloat(state.formData.ethics_val) >= 80 && hasFile('ethics')) { passedCount++; s.ethics = true; }
            if (parseFloat(state.formData.study_val) >= 3.2 && hasFile('study')) { passedCount++; s.study = true; }
            if (state.formData.fitness_check && hasFile('fitness')) { passedCount++; s.fitness = true; }
            if (state.formData.volunteer_check && hasFile('volunteer')) { passedCount++; s.volunteer = true; }
            if (state.formData.integration_check && hasFile('integration')) { passedCount++; s.integration = true; }

            return { percent: (passedCount / 5) * 100, passedCount, s };
        }

        // --- SCANNER SYSTEM ---
        let currentTargetId = null;
        function triggerUploadModal(id) {
            currentTargetId = id;
            document.getElementById('upload-modal').classList.remove('hidden');
            document.getElementById('scan-container').classList.remove('hidden');
            document.getElementById('scan-preview').classList.add('hidden');
            document.getElementById('scan-animation').classList.add('hidden');
            document.getElementById('scan-result-badge').classList.add('hidden');
            document.getElementById('scan-error-badge').classList.add('hidden');
            document.getElementById('smart-save-btn').disabled = true;
        }

        function handleSmartFileSelect(input) {
            const file = input.files[0]; if(!file) return;
            const reader = new FileReader();
            reader.onload = (e) => {
                const prev = document.getElementById('scan-preview');
                const cont = document.getElementById('scan-container');
                if(prev) { prev.src = e.target.result; prev.classList.remove('hidden'); }
                if(cont) cont.classList.add('hidden');
                
                const img = new Image();
                img.onload = () => {
                    const canvas = document.getElementById('hidden-canvas');
                    const ctx = canvas.getContext('2d');
                    canvas.width = 150; canvas.height = 150;
                    ctx.drawImage(img, 0, 0, 150, 150);
                    const pixels = ctx.getImageData(0, 0, 150, 150).data;
                    let redPixels = 0;
                    for(let i=0; i<pixels.length; i+=4) {
                        const r = pixels[i], g = pixels[i+1], b = pixels[i+2];
                        if (r > 120 && r > g * 1.5 && r > b * 1.5) redPixels++;
                    }
                    startScanning(redPixels > 40);
                };
                img.src = e.target.result;
            };
            reader.readAsDataURL(file);
        }

        function startScanning(isValid) {
            const anim = document.getElementById('scan-animation');
            if(anim) anim.classList.remove('hidden');
            setTimeout(() => {
                const sAnim = document.getElementById('scan-animation');
                const sBadge = document.getElementById('scan-result-badge');
                const eBadge = document.getElementById('scan-error-badge');
                const btn = document.getElementById('smart-save-btn');
                if(sAnim) sAnim.classList.add('hidden');
                if(isValid) {
                    if(sBadge) sBadge.classList.remove('hidden');
                    if(btn) btn.disabled = false;
                    showToast("Xác thực mộc đỏ thành công!");
                } else {
                    if(eBadge) eBadge.classList.remove('hidden');
                    showToast("Lỗi: Không tìm thấy sắc đỏ con dấu.");
                }
            }, 2500);
        }

        function saveSmartUpload() {
            const input = document.getElementById('smart-file-input');
            state.uploadedFiles = state.uploadedFiles.filter(f => f.criteriaId !== currentTargetId);
            state.uploadedFiles.push({ id: Date.now(), name: input.files[0].name, criteriaId: currentTargetId, hasStamp: true, date: new Date().toLocaleDateString() });
            updateUI(); closeModal('upload-modal');
            showToast("Đã cập nhật minh chứng xác thực.");
        }

        function renderUploadButtons() {
            document.querySelectorAll('.upload-area').forEach(area => {
                const id = area.dataset.id;
                const file = state.uploadedFiles.find(f => f.criteriaId === id);
                if(file) {
                    area.innerHTML = `<div class="flex items-center gap-2 p-2 bg-emerald-50 dark:bg-emerald-950 text-emerald-600 rounded-xl text-[9px] font-black uppercase shadow-sm border border-emerald-100 transition-all hover:scale-105">
                        <i data-lucide="check" class="w-3 h-3 text-slate-800"></i> Verified
                        <button onclick="removeFile(${file.id})" class="ml-2 bg-emerald-100 dark:bg-emerald-800 p-1 rounded-lg text-slate-800"><i data-lucide="x" class="w-2 h-2 text-emerald-600"></i></button>
                    </div>`;
                } else {
                    area.innerHTML = `<button onclick="triggerUploadModal('${id}')" class="w-full p-4 border-2 border-dashed border-slate-200 dark:border-slate-800 rounded-2xl text-slate-400 hover:border-blue-600 hover:text-blue-600 transition-all hover:bg-slate-50 dark:hover:bg-slate-800 flex flex-col items-center gap-2 group text-slate-800">
                        <i data-lucide="camera" class="w-6 h-6 group-hover:scale-110 transition-transform"></i>
                        <span class="text-[8px] font-black uppercase tracking-widest italic opacity-50 text-slate-800 dark:text-white">Nộp minh chứng</span>
                    </button>`;
                }
            });
            try { lucide.createIcons(); } catch(e) {}
        }

        function removeFile(id) {
            state.uploadedFiles = state.uploadedFiles.filter(f => f.id !== id);
            updateUI();
        }

        // --- TAB & UI MANAGEMENT ---
        function switchTab(tabId) {
            document.querySelectorAll('.tab-content').forEach(el => el.classList.remove('active'));
            const target = document.getElementById(`tab-${tabId}`);
            if(target) target.classList.add('active');
            document.querySelectorAll('.nav-btn').forEach(btn => {
                btn.classList.remove('active', 'text-blue-600', 'border-blue-600', 'font-extrabold', 'opacity-100');
                btn.classList.add('text-slate-400');
                if(btn.dataset.tab === tabId) {
                    btn.classList.add('active', 'text-blue-600', 'border-blue-600', 'font-extrabold', 'opacity-100');
                    btn.classList.remove('text-slate-400');
                }
            });
            if(tabId === 'ranking') renderRanking();
            if(tabId === 'evidence') renderEvidenceCenter();
        }

        function renderProfileForm() {
            const fields = [{k:'fullName', l:'Họ tên sinh viên'}, {k:'email', l:'Email định danh'}, {k:'phone', l:'Số điện thoại'}];
            const profileForm = document.getElementById('profile-form');
            if(profileForm) {
                profileForm.innerHTML = fields.map(f => `
                    <div class="space-y-2 text-slate-800 dark:text-white">
                        <label class="block text-[10px] font-black uppercase text-slate-400 ml-4 tracking-widest italic">${f.l}</label>
                        <input type="text" value="${f.k === 'email' ? state.currentUser : (state.userProfile[f.k] || '')}" 
                            ${f.k === 'email' ? 'disabled' : ''}
                            onchange="state.userProfile['${f.k}'] = this.value; saveToDb();"
                            class="w-full p-6 rounded-3xl bg-slate-50 dark:bg-slate-800 border-none font-bold shadow-inner text-sm ${f.k === 'email' ? 'opacity-50' : ''}">
                    </div>
                `).join('');
            }
        }

        function renderRanking() {
            const container = document.getElementById('rank-list');
            const mock = [{name: 'Thủ lĩnh Xuất sắc', score: 100}, {name: 'Sinh viên Gương mẫu', score: 90}, {name: 'Hạt giống Tiêu biểu', score: 70}];
            if(container) {
                container.innerHTML = mock.map((u, i) => `
                    <div class="flex items-center p-8 bg-slate-50 dark:bg-slate-900 rounded-[3rem] shadow-sm border border-slate-100 dark:border-slate-800">
                        <span class="text-4xl font-black italic mr-12 text-blue-600 opacity-20 italic">#${i+1}</span>
                        <div class="flex-1 text-slate-800 dark:text-white">
                            <h4 class="font-black text-sm uppercase italic">${u.name}</h4>
                            <p class="text-[9px] font-bold text-slate-400 mt-1 uppercase">Đã xác minh</p>
                        </div>
                        <div class="text-right text-ued dark:text-white"><span class="font-black text-4xl italic">${u.score}%</span></div>
                    </div>
                `).join('');
            }
            try { lucide.createIcons(); } catch(e) {}
        }

        function renderEvidenceCenter() {
            const container = document.getElementById('evidence-center');
            if(container) {
                container.innerHTML = state.uploadedFiles.map(f => `
                    <div class="flex items-center p-6 bg-white dark:bg-slate-900 border dark:border-slate-800 rounded-3xl shadow-sm text-slate-800 dark:text-white">
                        <div class="p-4 bg-emerald-50 dark:bg-emerald-900/30 text-emerald-600 rounded-2xl mr-6 rotate-6"><i data-lucide="check" class="w-5 h-5"></i></div>
                        <div class="flex-1 overflow-hidden">
                            <h5 class="font-black text-xs uppercase italic truncate">${f.name}</h5>
                            <p class="text-[8px] font-black text-slate-400 mt-1 uppercase tracking-widest">${f.criteriaId.toUpperCase()} • ${f.date}</p>
                        </div>
                    </div>
                `).join('');
                if(!state.uploadedFiles.length) container.innerHTML = '<div class="col-span-full py-20 text-center opacity-30 font-black italic uppercase text-[10px] tracking-widest">Hầm minh chứng trống</div>';
            }
            try { lucide.createIcons(); } catch(e) {}
        }

        function checkFinal() {
            const res = calculateProgress();
            const modal = document.getElementById('result-modal');
            const msg = document.getElementById('result-message');
            const icon = document.getElementById('result-icon-container');
            if(modal) modal.classList.remove('hidden');
            if(res.percent === 100) {
                msg.textContent = "=> ĐẠT SINH VIÊN 5 TỐT UED";
                icon.className = "inline-flex p-12 rounded-full mb-10 bg-emerald-100 text-emerald-600 shadow-xl scale-125 transition-transform animate-float";
                icon.innerHTML = `<i data-lucide="award" class="w-20 h-20 text-slate-800"></i>`;
            } else {
                msg.textContent = "HỒ SƠ CHƯA ĐỦ ĐIỀU KIỆN A (THIẾU MC)";
                icon.className = "inline-flex p-12 rounded-full mb-10 bg-rose-100 text-rose-600 shadow-xl";
                icon.innerHTML = `<i data-lucide="alert-octagon" class="w-20 h-20 text-slate-800"></i>`;
            }
            try { lucide.createIcons(); } catch(e) {}
        }

        // --- ASYNC CHAT FUNCTIONS ---
        function toggleChat() {
            const win = document.getElementById('chat-window');
            if(win) win.classList.toggle('hidden');
        }

        function sendMessage() {
            const input = document.getElementById('chat-input');
            const msg = input.value.trim();
            if(!msg) return;
            const history = document.getElementById('chat-messages');
            if(history) {
                history.innerHTML += `<div class="bg-ued text-white p-4 rounded-3xl rounded-tr-none text-right ml-10 shadow-sm transition-all animate-fade-in">${msg}</div>`;
                input.value = '';
                setTimeout(() => {
                    history.innerHTML += `<div class="bg-white dark:bg-slate-800 p-4 rounded-3xl rounded-tl-none mr-10 shadow-sm italic text-slate-500 transition-all animate-fade-in text-slate-800 dark:text-white">Rái Cá đã nhận được tin nhắn! Chúc bạn rèn luyện tốt. 🦦</div>`;
                    history.scrollTop = history.scrollHeight;
                }, 600);
            }
        }

        function showToast(msg) {
            const t = document.getElementById('toast');
            const m = document.getElementById('toast-msg');
            if(t && m) {
                m.textContent = msg;
                t.classList.remove('opacity-0', 'translate-y-[-20px]');
                t.classList.add('opacity-100', 'translate-y-0');
                setTimeout(() => {
                    t.classList.add('opacity-0', 'translate-y-[-20px]');
                    t.classList.remove('opacity-100', 'translate-y-0');
                }, 3000);
            }
        }

        function saveToDb() {
            if(!state.currentUser) return;
            const idx = state.db.findIndex(u => u.username === state.currentUser);
            if(idx !== -1) {
                state.db[idx].data = { formData: state.formData, uploadedFiles: state.uploadedFiles, userProfile: state.userProfile };
                localStorage.setItem(USER_DB_KEY, JSON.stringify(state.db));
            }
        }

        function closeModal(id) { document.getElementById(id).classList.add('hidden'); }
        function toggleTheme() { document.documentElement.classList.toggle('dark'); }

        window.addEventListener('load', () => {
            const saved = localStorage.getItem(USER_DB_KEY);
            state.db = saved ? JSON.parse(saved) : [];
            const sess = localStorage.getItem(SESSION_KEY);
            if(sess) {
                const u = state.db.find(x => x.username === sess);
                if(u) enterApp(u);
            }
            try { lucide.createIcons(); } catch(e) {}
        });
    </script>
</body>
</html>
