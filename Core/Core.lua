project "NexusGL-Core"
    kind "SharedLib"
    language "C++"
    cppdialect "C++20"
    staticruntime "off"

    targetdir (output_bin)
    objdir (output_int)

    pchheader "nxpch.h"
    pchsource "src/nxpch.cpp"

    files {
        "src/**.h",
        "src/**.cpp"
    }

    includedirs {
        "src",
        "vendor/spdlog/include",
        "vendor/GLFW/include"
    }

    links {
        "GLFW"
    }

    defines {
        "NX_PLATFORM_WINDOWS",
        "NX_BUILD_DLL"
    }

    filter "system:windows"
        links {
            "opengl32.lib"
        }

    filter "configurations:Debug"
        defines "NX_DEBUG"
        runtime "Debug"
        symbols "on"

    filter "configurations:Release"
        defines "NX_RELEASE"
        runtime "Release"
        optimize "on"

    filter "configurations:Dist"
        defines "NX_DIST"
        runtime "Release"
        optimize "on"