-- 只需要让 xmake 去下载官方支持好的 raylib
add_requires("raylib", "sqlite3")

target("basic_window")
    set_kind("binary")
    set_languages("c99")
    
    -- 添加源文件
    add_files("src/**/*.c")
    
    -- 添加头文件目录
    add_includedirs("include")
    add_includedirs("src")
    
    -- 绑定 raylib
    add_packages("raylib")
    
    -- 关键：向编译器注入 raygui 必须的宏实现
    add_defines("RAYGUI_IMPLEMENTATION")
    
    -- 绑定 sqlite3
    add_packages("sqlite3")
