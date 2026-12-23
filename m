Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011446;
	b=TqvOGxsrzGrg5gJiY+rnhRngbdagNYh8+X7dkqBCSOL0rlWGpQc2pj2UXrNz62ELRgpw
	 A+rZVINX64+NQwZXx9Mxm9u3/wi77EF1cv0CfY3k3vERMoRItKQYjWSnD052bUWFnZZG/
	 8BD3V92OBkytANKGCQ84LNhJjtQuCiVjsWYpLEgGJ+lrAArW7Z8CJbjGAMa/s/tmJbSRB
	 XIDONt/9XTGEL0nzmD0hopahZqX0t7BkJB8L3xG1RaNZg7VlAgoUvRQm2UZS90PBQma9S
	 w0EbXAWlSDAxrRHEK9xsiUBrGXDTMkUpbU9wvmQGU/dqg2odKJyZ+Z+b0TE3mdsfntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dd54NIlI3od5Ib9RwAybHMJ+Uxpkg2QZ/1K3lkDeLjc=;
	b=KEIbGuONZUPiSEM9lF23G6yzxSB2jYKatk83GOMEaO2q0EhTc2lOIcRYXFCpDNowH+E2
	 +AwWyC04Db6LaeoTroCaZA/6+Ui/ma8Umce9MoiNmnRxAwIIY+Z2TQQMysbVUTWz8Xkr9
	 abA9nWXIyGEhAvRf19u7OfXS7t1Z565XX11GKLkuRS1Nl7RUF8yakrCnl1+qNEkL+eEc+
	 7X7nMZxf9SBycoiPP7WHb+sow9RqH9LU46dXHxrcwnqgsuHgqgJpstnVo3Xt7FVWPPdsA
	 haiFOSMbWJnOO2Cj2ADOMBApbXkySry4mlOE1cD708Zym4C86DhdDnKJ+WgVXl5OPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c8AY/MFu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE91606A31A;
	Wed, 23 Dec 2026 07:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8AY/MFu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C121F000DC;
	Wed, 23 Dec 2026 07:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798011446;
	bh=Dd54NIlI3od5Ib9RwAybHMJ+Uxpkg2QZ/1K3lkDeLjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c8AY/MFubal9xWqYOfrAkIwWPLaS/sTWPaJPEULINRgtbW9MqqfDJ42P0+8JbiGch
	 WkyojimORWsnUD+v7d/UcZBWLKo50AqIUtq+ti2n/hhd+ooGLghFcdVG5PEoNWYJYG
	 r0ryETw93MJwKIWFiUVFtmM5DU2A8yFAqVPJ0Hg2azhCLc2d/j0wE7DZLScy3uMJNo
	 awuvYgsvFAZOw+N6wvjbSwke0vgOf6YRaPFnApm8FkduWfVZ+1I18j8CJHYHJZzNJB
	 slQQJyzu8EXv8sy1L3UbpS94jp0Dkr+exkEaftVh/FvEi63psT+RGaep7XZX5ihvGX
	 qn2P10v0swgHA==
Message-ID: <sashiko-outbox-285736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anurag Pateriya" <anurag.pateriya@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
In-Reply-To: <20261223-adsp_ss_dumps_parse-v5-1-f8e0be27349a@oss.qualcomm.com>
References: <20261223-adsp_ss_dumps_parse-v5-1-f8e0be27349a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 07:37:25 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] remoteproc: qcom: duplicated phdr filter in
  qcom_register_dump_segments()
- [Low] remoteproc: qcom: broken RSC_TRACE translation in
  adsp_da_to_va()
- [Low] remoteproc: qcom: unused write-only mpss_reloc field left in
  qcom_q6v5_mss
--

commit cfe9f10f93e8fef1effdcfd036254185fa878f37
Author: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

remoteproc: qcom: Fix coredump segment addresses for relocatable firmware

This commit adjusts coredump segment registration in the Qualcomm
remoteproc drivers to use runtime physical addresses for relocatable
firmware images, updates da_to_va() and the MSS dump callback to match,
and removes unused mem_reloc fields.

> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_c=
ommon.c
> index 5294e327f1587..eb387b9a808e6 100644
> --- a/drivers/remoteproc/qcom_common.c
> +++ b/drivers/remoteproc/qcom_common.c

[ ... ]

> @@ -316,8 +331,29 @@ int qcom_register_dump_segments(struct rproc *rproc,
>  		if (!phdr->p_memsz)
>  			continue;
> =20
> -		ret =3D rproc_coredump_add_segment(rproc, phdr->p_paddr,
> -						 phdr->p_memsz);
> +		if (phdr->p_flags & QCOM_MDT_RELOCATABLE)
> +			relocatable =3D true;
> +
> +		if (phdr->p_paddr < min_addr)
> +			min_addr =3D phdr->p_paddr;
> +	}
> +
> +	for (i =3D 0; i < ehdr->e_phnum; i++) {
> +		phdr =3D &phdrs[i];
> +
> +		if (phdr->p_type !=3D PT_LOAD)
> +			continue;
> +
> +		if ((phdr->p_flags & QCOM_MDT_TYPE_MASK) =3D=3D QCOM_MDT_TYPE_HASH)
> +			continue;
> +
> +		if (!phdr->p_memsz)
> +			continue;
> +
> +		da =3D relocatable ? mem_phys + (phdr->p_paddr - min_addr)
> +				 : phdr->p_paddr;
> +
> +		ret =3D rproc_coredump_add_segment(rproc, da, phdr->p_memsz);
>  		if (ret)
>  			return ret;
>  	}

[Severity: Low]
Could the three phdr filter checks be factored into a small static helper
shared by both loops, similar to q6v5_phdr_valid() in qcom_q6v5_mss.c?
Keeping them in one helper avoids duplicating the predicate and prevents
the two passes from diverging and breaking the phdr->p_paddr >=3D min_addr
invariant.

[ ... ]

> diff --git a/drivers/remoteproc/qcom_q6v5_adsp.c b/drivers/remoteproc/qco=
m_q6v5_adsp.c
> index 23fabf4ce84df..95549d415bdec 100644
> --- a/drivers/remoteproc/qcom_q6v5_adsp.c
> +++ b/drivers/remoteproc/qcom_q6v5_adsp.c

[ ... ]

> @@ -488,7 +487,7 @@ static void *adsp_da_to_va(struct rproc *rproc, u64 d=
a, size_t len, bool *is_iom
>  	struct qcom_adsp *adsp =3D rproc->priv;
>  	int offset;
> =20
> -	offset =3D da - adsp->mem_reloc;
> +	offset =3D da - adsp->mem_phys;
>  	if (offset < 0 || offset + len > adsp->mem_size)
>  		return NULL;

[Severity: Low]
Can this break RSC_TRACE buffer lookups in adsp_da_to_va() for relocatable
firmware when adsp->has_iommu is set?

In that case, adsp_parse_firmware() calls rproc_elf_load_rsc_table() and
rproc_handle_trace() stores rsc->da from .resource_table verbatim without
relocation.

rproc_trace_read() later passes that link-time address to rproc_da_to_va().
Subtracting adsp->mem_phys instead of adsp->mem_reloc causes debugfs trace
reads to fail when the runtime base differs from the linked base.

[ ... ]

> diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom=
_q6v5_mss.c
> index dd052a62b8583..2e2d35817bbef 100644
> --- a/drivers/remoteproc/qcom_q6v5_mss.c
> +++ b/drivers/remoteproc/qcom_q6v5_mss.c
> @@ -1633,7 +1633,7 @@ static void qcom_q6v5_dump_segment(struct rproc *rp=
roc,
>  {
>  	int ret =3D 0;
>  	struct q6v5 *qproc =3D rproc->priv;
> -	int offset =3D segment->da - qproc->mpss_reloc;
> +	int offset =3D segment->da - qproc->mpss_phys;
>  	void *ptr =3D NULL;

[Severity: Low]
Should mpss_reloc also be removed from struct q6v5 along with its writes
in q6v5_mpss_load() and q6v5_alloc_memory_region()?  This change removes
the only remaining reader of qproc->mpss_reloc, leaving it write-only.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-adsp_ss_du=
mps_parse-v5-1-f8e0be27349a@oss.qualcomm.com?part=3D1
