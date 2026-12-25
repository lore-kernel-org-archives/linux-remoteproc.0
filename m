Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157599;
	b=vOj8Nwgdp2igOq0gqWFQMUunYR/Idn4t3dVigvYcQtjM+yLI/GHG6eIr7kwNByA3oR94
	 x42HlgfubBHd+7niABJp3PExW4xESUJLaczEWZEKaw0QGn7VItBFXmOH6Ti61HR5Uyx0H
	 pqRHBUPawUYe8WMzqooENFeLh9jMms7NyyZdovm2q7dtNkP2eHyOpuIZ/7FhoXtr0m19H
	 s8C8TWOSruzPuQIkMK18Gpssfjm94F/n4fTR9udYAwIN986wtyeWnncmUXHiitzbZLHBc
	 vpzkz1/zW2sNEERkWM/RWrOgFYuH4IGSSvgMajTXNx6EDqhteLW0PeNG5GR/RSCto5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jAeh7mZkGj9woAgdiEG4S5lQ00taMv9ugyDIT7lGwqI=;
	b=sbMeAr/0givTUrXCIGhza82oHn7MyGiD7moDIgsoh9v++L56egipmhJIohu8KZjlNJKr
	 RttatAKN8QbvQNgCKwopXSufx0Hc3UV1Uw3NVhqUFBbJxgyBSSF8XkO+yOzJ6AG5jfaZQ
	 iW/xPGjSPxFnt6R1cgZLrY+MCawETV6VDzrhSlQ53waE1Ju0/YUU+cdJfSmlofep/fj+U
	 jsgdB34zVxhneNsuLKeLqLLlCi1TC4PmK6B0apdJCDg+TF/dW8KRz6MWXDRjc3WsWUy4w
	 evUYCYlQxISKKNTt2ErYDXyd3qHooju7A/vIS9tSHsr0GKmA8Dz5/C6BJiLeiMPAenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdO0lU6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A988606A31A
	for <linux-remoteproc@vger.kernel.org>; Fri, 25 Dec 2026 00:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FdO0lU6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527621F000D9;
	Fri, 25 Dec 2026 00:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157599;
	bh=jAeh7mZkGj9woAgdiEG4S5lQ00taMv9ugyDIT7lGwqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FdO0lU6azvpDK0Mfzkmd6KgfZ/DWvHMaucPv8g6KV5PIpp0/k7E0jwwRzlt9w6lH1
	 W6YBsFqtx34FzPgL1rZZd5IJgiZh0hl+DMeRcsExI8ZBsROcWkHnwwOTyJTJNa0MQx
	 d0CUYwwfIVeBmaULzp96qkrgl3nY4R3a2XxBupwFi42xp/PMKbeIPyawfGh8i2mMbG
	 VWIL7XRkLeMUZPk/Yl3L6TU0mmLOj1LQZvEQktSIsZNfwpt4ql3SQ/KjNAMBzooTfg
	 Ba1jkMWYdIfiK/SHuGpBVDyZ3M5Z22NmpEsJHEp3IJsKPSI1rIopEOcOTK0WyzP6wY
	 4+P6dGnsnFUbQ==
Message-ID: <sashiko-outbox-287771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] remoteproc: validate ELF section-name bounds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261224234533.2358107-1-shawnq1@163.com>
References: <20261224234533.2358107-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 00:13:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] remoteproc: find_table() bounds check bypassed by
  optional-table drivers
- [Low] remoteproc: Fixes tag cites ELF64 refactor instead of
  introducing commit
- [Low] remoteproc: find_table() logs spurious dev_err() on
  sectionless/SHN_UNDEF ELFs
- [Low] remoteproc: quadratic per-section memchr() scan in find_table()
--

commit b1472942d4fa50d528584cfe1c8698dd883c548e
Author: Shawn Shao <shawnq1@163.com>

> remoteproc: validate ELF section-name bounds
>
> find_table() uses the section-name string table and each section's
> sh_name without checking that the table lies in the firmware image or tha=
t a
> name is terminated within the table. A malformed ELF can therefore make
> strcmp() read past the firmware allocation while searching for
> .resource_table.
>
> Validate the string-table range, each name offset, and the terminating NUL
> before comparing a section name.
>
> Fixes: f31e339f1b9b ("remoteproc: Add elf64 support in elf loader")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Should the Fixes tag point to 400e64df6b23 ("remoteproc: add framework for
controlling remote processors") instead?  f31e339f1b9b ("remoteproc: Add
elf64 support in elf loader") only generalized the existing ELF32 code,
which already read the section-name table and called strcmp() on sh_name
without bounds checks.

> diff --git a/drivers/remoteproc/remoteproc_elf_loader.c b/drivers/remotep=
roc/remoteproc_elf_loader.c
> index 0eb4d53d1c168..819e8e3d737cb 100644
> --- a/drivers/remoteproc/remoteproc_elf_loader.c
> +++ b/drivers/remoteproc/remoteproc_elf_loader.c

[ ... ]

> @@ -301,13 +303,26 @@ find_table(struct device *dev, const struct firmwar=
e *fw)
>  	/* Compute name table section header entry in shdr array */
>  	name_table_shdr =3D shdr + (shstrndx * elf_shdr_get_size);
>  	/* Finally, compute the name table section address in elf */
> -	name_table =3D elf_data + elf_shdr_get_sh_offset(class, name_table_shdr=
);
> +	name_table_offset =3D elf_shdr_get_sh_offset(class, name_table_shdr);
> +	name_table_size =3D elf_shdr_get_sh_size(class, name_table_shdr);
> +	if (name_table_offset > fw_size ||
> +	    name_table_size > fw_size - name_table_offset) {
> +		dev_err(dev, "Section name table is out of bounds\n");
> +		return NULL;
> +	}
> +	name_table =3D elf_data + name_table_offset;

[Severity: Medium]
Should this validation also live in rproc_elf_sanity_check()?

Because find_table() returns NULL on a bounds failure,
rproc_elf_load_rsc_table() maps it to -EINVAL, which is indistinguishable
from an absent .resource_table.  Drivers with optional resource tables
(callers of rproc_elf_load_rsc_table_optional() and pru_rproc_parse_fw())
treat -EINVAL as non-fatal and continue booting the malformed ELF.

In pru_rproc_parse_fw(), ignoring -EINVAL proceeds directly to
pru_rproc_find_interrupt_map() and an unchecked strcmp() on the same
section names.  mtk_scp also uses rproc_elf_sanity_check() without calling
find_table(), leaving scp_elf_read_ipi_buf_addr() unprotected.

[Severity: Low]
Will this log a spurious error on valid stripped ELFs or ELFs with
shstrndx =3D=3D SHN_UNDEF?

rproc_elf_sanity_check() allows a sectionless ELF (e_shoff =3D=3D 0,
e_shnum =3D=3D 0, e_shstrndx =3D=3D 0) to reach find_table().  In that case
name_table_shdr aliases the ELF header, so elf_shdr_get_sh_offset() reads
header fields such as e_entry and triggers dev_err() whenever that value
exceeds fw_size.

Similarly, when shnum > 0 and shstrndx =3D=3D SHN_UNDEF, section 0 (SHT_NUL=
L)
has sh_size =3D=3D 0, so the first loop iteration fails name >=3D name_tabl=
e_size
and logs dev_err().  Returning NULL early when !shnum || shstrndx =3D=3D
SHN_UNDEF would avoid both.

> =20
>  	for (i =3D 0; i < shnum; i++, shdr +=3D elf_shdr_get_size) {
>  		u64 size =3D elf_shdr_get_sh_size(class, shdr);
>  		u64 offset =3D elf_shdr_get_sh_offset(class, shdr);
>  		u32 name =3D elf_shdr_get_sh_name(class, shdr);
> =20
> +		if (name >=3D name_table_size ||
> +		    !memchr(name_table + name, '\0', name_table_size - name)) {
> +			dev_err(dev, "Section name is out of bounds\n");
> +			return NULL;
> +		}
> +
>  		if (strcmp(name_table + name, ".resource_table"))
>  			continue;

[Severity: Low]
Can calling memchr() on every iteration make find_table() quadratic?

On a malformed ELF with a large string table ending in a single NUL byte
and thousands of section headers pointing to sh_name =3D=3D 0, memchr() sca=
ns
the entire string table on each iteration while holding rproc->lock,
potentially stalling boot or triggering a soft lockup.

Scanning backwards from name_table_size - 1 once before the loop to find
the last NUL byte would make the per-section check O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224234533.2358=
107-1-shawnq1@163.com?part=3D1
