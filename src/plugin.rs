use std::io::{self, Read, Write};

pub fn unpack<R: Read, W: Write>(mut input: R, mut output: W) -> io::Result<()> {
    io::copy(&mut input, &mut output)?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::unpack;

    #[test]
    fn template_unpack_copies_input() {
        let mut output = Vec::new();

        unpack("template input".as_bytes(), &mut output).unwrap();

        assert_eq!(output, b"template input");
    }
}