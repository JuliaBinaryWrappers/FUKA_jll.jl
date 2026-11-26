# Use baremodule to shave off a few KB from the serialized `.ji` file
baremodule FUKA_jll
using Base
using Base: UUID
using MPIPreferences
Base.include(@__MODULE__, joinpath("..", ".pkg", "platform_augmentation.jl"))
import JLLWrappers

JLLWrappers.@generate_main_file_header("FUKA")
JLLWrappers.@generate_main_file("FUKA", Base.UUID("5cb347a4-6829-525a-8e6a-debf4a378c8b"))
end  # module FUKA_jll
