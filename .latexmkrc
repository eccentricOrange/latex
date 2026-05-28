# .latexmkrc
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');

sub makeglossaries {
    my $file = $_[0];
    # Strip the directory path, leaving just the base filename
    $file =~ s/^.*[\/\\]//;
    # Execute makeglossaries inside the auxiliary directory
    system("makeglossaries -d '$aux_dir' '$file'");
}