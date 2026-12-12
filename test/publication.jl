@testset "Publication regressions" begin
    @test PraxoCore.put! === Base.put!
    tools = ToolRegistry()
    tool = FuncTool("echo", "Echo", identity)
    @test register!(tools, tool) === tool
    @test tools.tools["echo"] === tool
    allowlist = CheckpointAllowlist()
    register!(allowlist, "example")
    @test unmarshal(allowlist, marshal(allowlist, "example", "ok")) == "ok"

    @testset "Standalone README examples" begin
        readme = read(joinpath(@__DIR__, "..", "README.md"), String)
        examples = collect(eachmatch(r"```julia\r?\n(.*?)```"s, readme))
        executed = 0
        for example in examples
            source = example.captures[1]
            occursin("using Pkg", source) && continue
            mktempdir() do directory
                path = joinpath(directory, "example.jl")
                write(path, source, "\n", raw"""
                @assert agent isa Agent
                if @isdefined(result)
                    @assert result.output == "hello"
                else
                    @assert run_agent(agent, Session("readme"), "hi").output == "done"
                end
                """)
                project = dirname(Base.active_project())
                command = `$(Base.julia_cmd()) --startup-file=no --project=$project $path`
                @test success(pipeline(command; stdin=devnull, stdout=stdout, stderr=stderr))
            end
            executed += 1
        end
        @test executed == 2
    end
end
