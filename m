Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508465;
	b=VhA+RV4rKqZujrJPF28flH9DOg/E14k9g3zLL2O6DC69JQ4hWSpNSsDM9MKA1ZmeaT3v
	 lIJ4clGLy/L8DNp0QsZHwL4nSE0Nt0JmvgSbAzUXOydONAQFi/0Bv1pEYBgkqi87I6Emb
	 RK9glHxkl3AMb2ph+LPVFVUtUQ8TblRAYHwiE8Mb+J9rmz0wv+DVfP51hErPY9gC7SVNL
	 Xl9Nj5qvognpEKhlPRfcTvfx9ybOTFMPgXKdgsOyNlYXa3bhnsHNGs90YZUj4cueOPNaV
	 zeCM2gTAd8KycntJOTtbrLDOAtu7yOf7qVm6XxMF/3pAeVe1yH87WvphRjMTQmo/SMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S2e0RHPxmW1uhyG0zJCikAQIyGxYnQvUnDcz4/PuJ98=;
	b=x8ZLqR7wbQkFiuHnZ3FVdGYK+mkuMtqpUNGV6iCaVv2LC+MkitosZT6sT9tLQWUkaJxo
	 j8llf5reUo7fyR1Vo1eVW6YWmPDA6N2pPO9xoANuQsno8NC1bg5ZCYob54Igx0phTovi/
	 a90P1096PcMLvCQNeHnlNxrtnv4JoHdoc5nWxovJXpFcXx8Kr+UM6EircZvqmRtFYdGdK
	 0IaF4uSSwnyTm34FI1kxd6iuO8yKQyQY65vq3nmVN7V2XqmAoEy6XeBKq9Siw3BPMiqmg
	 8Wj7SMu6Z4VqUIVD7c+pFiqfHhzecfZBbNcnup/nYSc6X+vHEetFxSXeAU6kMf4wAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEsfc+od;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8E4606A31F;
	Tue, 29 Dec 2026 01:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEsfc+od
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F811F000DA;
	Tue, 29 Dec 2026 01:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508465;
	bh=S2e0RHPxmW1uhyG0zJCikAQIyGxYnQvUnDcz4/PuJ98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JEsfc+odYmDAsvpmbXaTMCPl9Rk7AQZIGBDPc6BkfbkhsZ7iFpYYkCawd42864sVP
	 tOw03S9neRIULpGtqRTx1COwBYltKJfP5JPBEg0cnJxqchGlUPoSVjp/EBnx+aF/gc
	 LWbxBaedhB9tSngPpwTIjPVNi+0PsqI39rnpItYatE3vPj0AxyxG6UDvxuT8iLHfMF
	 5y7ABnriHjKqIeUY6U+oCuuz0ZD8OJWz7WFv+BJTJXpdLsVn8kYFwVxLUUNUYs3PAg
	 nNRso9UY1pA11h7fbM1HiVs63+NYtv+Gor7B9SOx/qRCwhsckoQ1ZKbzvgDN7EZQff
	 /gsgdXKAcfyWQ==
Message-ID: <sashiko-outbox-291042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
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
Date: Tue, 29 Dec 2026 01:41:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] misc: fastrpc: missing Fixes trailer for commit 5bdab8e3f765
--

commit 8a327670a1a4761025d481e05dba8695f1fd8028
Author: Chia-I Wu <olvaffe@gmail.com>

> misc: fastrpc: skip remote heap with iommu passthrough
>
> Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
> remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
> When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
> fails with -EINVAL. Skip iommu_map/iommu_unmap instead.
>
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>

[Severity: Low]
This looks like a bug fix for IOMMU passthrough domains.  Should this
include:

  Fixes: 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc=
 IOMMU domain")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D3
