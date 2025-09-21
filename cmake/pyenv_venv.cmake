function(pyenv_venv)
    find_package(ament_cmake_venv REQUIRED)

    set(options)
    set(oneValueArgs PYTHON)
    set(multiValueArgs)
    cmake_parse_arguments(PARSE_ARGV 0 arg
        "${options}" "${oneValueArgs}" "${multiValueArgs}"
    )

    if(NOT DEFINED arg_PYTHON)
        message(FATAL_ERROR "PYTHON argument is required")
    endif()

    # Install the specified Python version using pyenv if not already installed
    execute_process(
        COMMAND pyenv install -s "${arg_PYTHON}"
        RESULT_VARIABLE _pyenv_install_result
    )
    if(NOT _pyenv_install_result EQUAL 0)
        message(FATAL_ERROR "Failed to install Python version ${arg_PYTHON} with pyenv.")
    endif()
    unset(_pyenv_install_result)

    set(_cmd
        "eval \"$(pyenv init -)\""
        "pyenv shell ${arg_PYTHON}"
        "export PATH=$(pyenv root)/shims:$PATH"
        "python -m pip install --upgrade pip virtualenv"
        "python -m virtualenv ${venv_dir}"
        ". ${venv_dir}/bin/activate"
    )
    list(JOIN _cmd " && " _cmd)
    add_custom_command(
        OUTPUT "${venv_dir}"
        COMMAND sh -c "${_cmd}"
        VERBATIM
    )
    unset(_cmd)

    add_custom_target("${target_venv}" ALL
        DEPENDS "${venv_dir}"
    )
endfunction()