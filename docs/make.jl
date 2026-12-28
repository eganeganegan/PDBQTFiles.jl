using Documenter
using PDBQTFiles

makedocs(
    sitename="PDBQTFiles.jl",
    modules=[PDBQTFiles],
    checkdocs=:exports,
    remotes=nothing,
    format=Documenter.HTML(
        prettyurls=get(ENV, "CI", "false") == "true",
        edit_link="main",
        repolink="https://github.com/eganeganegan/PDBQTFiles.jl",
        canonical="https://eganeganegan.github.io/PDBQTFiles.jl/stable/",
    ),
    pages=[
        "Getting started" => "index.md",
        "API reference" => "api.md",
    ],
)

if get(ENV, "GITHUB_ACTIONS", "false") == "true"
    deploydocs(
        repo="github.com/eganeganegan/PDBQTFiles.jl.git",
        devbranch="main",
        versions=["stable" => "v^", "v#.#.#", "dev" => "dev"],
    )
end
