BeforeAll{
    #Load This File
     $fileName = $PSCommandPath.Replace('.Tests.ps1','.ps1')
     $functionName = 'Get-MFCaseTestValue'
    . $fileName
}
Describe 'Check Clean Environment' {
    BeforeAll {
        write-warning "PSCommandPath: $psCommandPath; scriptToLoad: $($PSCommandPath.Replace('.Tests.ps1','.ps1'))"
    }
    It 'Should have loaded the script directly, not from the module' {
        $PSCommandPath.Replace('.Tests.ps1','.ps1')|should -be $fileName
        (get-command $functionName).source |should -BeNullOrEmpty
    }
}

Describe 'Get-MFCaseTestValue' {
    It 'Should return the expected string' {
        Get-MFCaseTestValue | Should -BeExactly '4ce21793-6112-4269-9a7a-f972edbd5327'
    }
}