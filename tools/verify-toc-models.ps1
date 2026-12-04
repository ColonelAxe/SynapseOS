$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$modelRoot=Join-Path $root 'addons/core/models'
$before=@{};Get-ChildItem -LiteralPath $modelRoot -Filter *.p3d|ForEach-Object {$before[$_.Name]=(Get-FileHash -LiteralPath $_.FullName).Hash}
& (Join-Path $PSScriptRoot 'create-toc-models.ps1')
$out=Join-Path $root '.hemttout/rebuild-model-check';New-Item -ItemType Directory -Force $out|Out-Null
foreach($file in Get-ChildItem -LiteralPath $modelRoot -Filter *.p3d){
    if($before[$file.Name] -ne (Get-FileHash -LiteralPath $file.FullName).Hash){throw "Non-reproducible model: $($file.Name)"}
    $json=Join-Path $out ($file.BaseName+'.json')
    if(Test-Path -LiteralPath $json){Remove-Item -LiteralPath $json -Force}
    & hemtt utils p3d json $file.FullName $json
    if($LASTEXITCODE -ne 0){throw "Model format rejected: $($file.Name)"}
    $model=Get-Content -LiteralPath $json -Raw|ConvertFrom-Json
    if($model.lods.Count -ne 2 -or $model.lods[1].type_name -ne 'Geometry'){throw "Missing model geometry: $($file.Name)"}
    if($model.lods[0].faces.Count -lt 6){throw "Empty visual mesh: $($file.Name)"}
    if($file.BaseName -in @('atlas_monitor','atlas_tripod','atlas_workstation','atlas_projection_screen')){
        $tag=@($model.lods[0].taggs|Where-Object {$_[0] -eq 'screen'})
        if($tag.Count -ne 1){throw "Missing screen selection: $($file.Name)"}
        if($tag[0][1].Count -ne ($model.lods[0].points.Count+$model.lods[0].faces.Count)){throw "Invalid screen selection weights: $($file.Name)"}
    }
    Write-Output "PASS $($file.Name): deterministic, visual LOD, geometry LOD, selection checks"
}
