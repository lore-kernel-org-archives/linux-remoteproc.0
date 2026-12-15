Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347544;
	b=heocKcu04aUcApWbYsEv4kHHztByJslFpsp0/TOZj+IKx48S2WijvqDEq5Al2AYxuh6b
	 /F3X/4q1YbCzPB/KmxtKVSfkAGIK18DM6d172U7tIaXL6GZKUM9F1fmMhT2FulgReWeer
	 I8XZXID2c82kSxUovBVeJ4+vCr2gUBTKskqhTGyqW0kTq9u89osLEOXlF1V7An8M9FrNW
	 IIyid4lfQlg23CgcxiKYmhS0O8TLX1G8nt249y3BPnD68PzKUgULtDIRD/zc5hHsZbPYB
	 D27cIhsKNgOgXa8UtmjDoLnN0DC8g/YJGJSwWpZ2j8U+seWFvJmJ30vAY/5ovwKEFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
	b=pwbpa9lBG3kftDKEVsdyRvsG6AasSmmoiYW7NXcIDRF8/XCVHUD5hN204hhMaOZumhje
	 f0b958cbAliVwV4OIl0ShAiw0JA411QP5UbeH5VuR/BM6DZVThj2KAPZJGkan5izz/3Nn
	 XsV5Byvr8T+859p+ce+ApyjSWyWse/bh6/096YgZtWuDBl+JWDs8IdOrEtBw/rEiQyBTe
	 8zYWEPG/o3W3YPvbtEOpBUTLBMaPcaEFa9pRrBgpS1qwfm49eQfjm3gfSVncxqTOdb3q8
	 lw6QWgjPBAW71Xm7gGglGaeJfXo/p5+SyVs5I3ENA+EIQYn96pLcBakpNs95xmH8Tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hDIOpZTj;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55776606A321
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 15:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55776606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hDIOpZTj
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efe591a1f6so3852085ad.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 07:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797347544; x=1797952344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=hDIOpZTj/wof+C9rG9+PMjqIuWb6tZYgMYfhXCgbKoUzzuGcWb1jiZMXFZGLTY8ikm
         1lTRzCtiZmDnt74x94v1sJL7/F18BqxNfWz2jTBvAKMPsLDEMXMUszMjeOdhr61JTn9u
         nDhX7rj3GFSa+ot4ZV43XDYDBFGNxhzCC4urjPU38EWSqc+hBmSTdxDlDD9sqTc8oGyl
         lSLAJEFgq1FryW6t4/Is5YKqrmB0PZrrF55x0rQCdKucwu5UMa/+C7zCyJknrR2LoII/
         KRohuvD3DycAWiVc0p05v1bcpd4+Yjh6nnXqg09G3yzgdN6NlX4HKFEPflAVG9Z2HFrc
         PXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347544; x=1797952344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUmAUWVYMwe1u8jXVepX/4mriuBe48zPf11YCOdgb/s=;
        b=Pu/r3FF5pqeLrybWFdchgiVtVi1whd3rc1J6y+gXEbGkrahPydSWtzqNp/bfzFMZZj
         zkkpUFurD5O0UBorwR8D/GvJOvP6OxO5IXTQzKsaLxZxMVNVIP3h4aP0WOlNmFaDOfHa
         ON1kQHjuDeiMQJWoVC4BWe33d9uMsjHX4X//vzpv7AJ7YDPHFukO0n1RAasqRO8dAR1B
         hrAUUo4HYTWY+n83aXe+yMXW8+Xx2u7L9dWlutFc9gyd+sG9FTlhMXwkllfCr2WVUxz7
         i2ShCGPyoPlHiQ4O9H/7OJUpDdaANytXg1VYuwlBoFA7FYlLlttHTpo1VaU9wR1k7+MV
         /wyA==
X-Forwarded-Encrypted: i=1; AL+hErF030f8aJ/EP/R51qLv0T1bVXorPoxCFhfDKNW9WNgjVGn1tA2Zf/6q6w3feWUtCClOs+OCyFznxppfba7oIc48@vger.kernel.org
X-Gm-Message-State: AB4q+uG6gY0LAybYauUw2Fy6dJ4BQSuVuGFhUB/8dAxBuEydcAif4NiX
	XLGsPjzil50I0VG3GM/mE4+wzVEoaRTtzIeseqWjTQv9xmrAZz4bnzf4mHs0WGRwk7U=
X-Gm-Gg: AZFdTZccsnN0feS2uxA1RkYstjjFXFlyNrj4QdmQ40MzugNHHZSN3RtMENGQvqXBBU8
	8BUgsqg5osEPsoAfKjYb5KU7RfwXORybpABdQbjwBtBDaCuzGAU8lHjwjYdPyyE8SwpvSIXbMV+
	G8XGaZJRqCiBBc/eGejvRhUJK7tHEU3J9y31oz5/V+r0Z0BBa+ce//enZt8qHgAwX8Xl8ER6ZpU
	16BM7L4JhB21GOznrrugiYUSwIAXxP8EXpGvi2uYZEsw1SERk2Io7r2vxoWLaOEAzj9393cDh84
	Is3RD9vWQabCQ86Vlpv2T2wHYJYOh6mErk1G7bX1WiGFFXB2yy6UzgHQjSEAQzLTK0IaTiwNwxn
	+TiyeofMmgLNuuH5jNX8mYENgCcHORdjvdExiF6TiE/EUtQUtgCtlGZ+oIjCtC3q7Zzx2LxEyft
	O5VXrx0gLiYCtxGqv1nTUhA5Qp/0Mgbu7GPDswGaH4j3M2FAIJ8t2IJhIhxQMk3jJns18oCPrTN
	48F3AgYYDoUtJ7F2+6HBE7kQof+0mJxVQKn9nveinbvEGcCmdeE1KFIoHhRPpZ9DChiM10IjS+M
	BKeNxWUtOA7VlwxCDYHXgU29JndCFCVFtNaJdWtbey806J8YWzsY7g==
X-Received: by 2002:a17:902:fd87:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f4a93e1ff2mr87938975ad.56.1797347543493;
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:a847:ecde:8aee:8e8c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56039sm21890785ad.27.2026.12.15.07.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:12:23 -0800 (PST)
Date: Tue, 15 Dec 2026 09:12:20 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v24 3/6] remoteproc: Introduce optional release_fw
 operation
Message-ID: <ayFY1I0Ot4Bik0sC@p14s>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-3-d447103b16aa@foss.st.com>

Hi,

I spent a fair amount of time looking at this set.  My comments will be
scattered over several patches, starting with this one.

On Fri, Dec 11, 2026 at 02:51:53PM +0100, Arnaud Pouliquen wrote:
> The release_fw operation allows releasing remote processor resources
> configured during rproc_parse_fw() and rproc_load_segments().
> For example, it can release carveouts mapped during these operations.
> 
> This operation is invoked in the following cases:
>  - When an error occurs during remote processor boot.
>  - When an error occurs during remote processor recovery start.
>  - After stopping the remote processor.
> 
> This operation is required for the remoteproc_tee implementation following
> a stop or upon encountering an error. Since the remoteproc image is loaded
> during resource table parsing, multiple failure scenarios may occur prior
> to remote processor startup, including issues with resource handling and
> carveout allocation.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> 
> ---
> 
> Updates from version 18:
> - Rewrite rproc_ops::release_fw documentation
> - Improve commit message
> 
> Updates from version 16:
> - Removed the rproc:load_fw() ops introduced in previous version.
> - Removed duplicate calls to rproc_release_fw in rproc_fw_boot and rproc_boot.
> ---
>  drivers/remoteproc/remoteproc_core.c     | 6 ++++++
>  drivers/remoteproc/remoteproc_internal.h | 6 ++++++
>  include/linux/remoteproc.h               | 5 +++++
>  3 files changed, 17 insertions(+)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index 49ea577cae81..390d68470c7c 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1869,6 +1869,8 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  
>  	/* boot the remote processor up again */
>  	ret = rproc_start(rproc, firmware_p);
> +	if (ret)
> +		rproc_release_fw(rproc);
>  
>  	release_firmware(firmware_p);

Releasing the FW image on the secure side should be part of of
rproc_resource_cleanup() rather than peppered thoughout the code as it is
proposed here.

>  
> @@ -2020,6 +2022,8 @@ int rproc_boot(struct rproc *rproc)
>  		}
>  
>  		ret = rproc_fw_boot(rproc, firmware_p);
> +		if (ret)
> +			rproc_release_fw(rproc);
>  
>  		release_firmware(firmware_p);
>  	}
> @@ -2072,6 +2076,8 @@ static int __rproc_shutdown(struct rproc *rproc, bool force)
>  
>  	rproc_disable_iommu(rproc);
>  
> +	rproc_release_fw(rproc);
> +
>  	/* Free the copy of the resource table */
>  	kfree(rproc->cached_table);
>  	rproc->cached_table = NULL;
> diff --git a/drivers/remoteproc/remoteproc_internal.h b/drivers/remoteproc/remoteproc_internal.h
> index d587a3301811..fa6c43c72a4b 100644
> --- a/drivers/remoteproc/remoteproc_internal.h
> +++ b/drivers/remoteproc/remoteproc_internal.h
> @@ -275,4 +275,10 @@ bool rproc_u64_fit_in_size_t(u64 val)
>  	return val <= SIZE_MAX;
>  }
>  
> +static inline void rproc_release_fw(struct rproc *rproc)
> +{
> +	if (rproc->ops->release_fw)
> +		rproc->ops->release_fw(rproc);
> +}
> +
>  #endif /* REMOTEPROC_INTERNAL_H */
> diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
> index 80488b6077e1..7ecb5754a678 100644
> --- a/include/linux/remoteproc.h
> +++ b/include/linux/remoteproc.h
> @@ -93,6 +93,10 @@ enum rsc_handling_status {
>   * @panic:	optional callback to react to system panic, core will delay
>   *		panic at least the returned number of milliseconds
>   * @coredump:	  collect firmware dump after the subsystem is shutdown
> + * @release_fw:	Optional function to release resources allocated during
> + *		parse_fw() or load() operations. This function is called after
> + *		stopping the remote processor or in case of an error during the
> + *		boot or recovery sequence.
>   */
>  struct rproc_ops {
>  	int (*prepare)(struct rproc *rproc);
> @@ -118,6 +122,7 @@ struct rproc_ops {
>  	u64 (*get_boot_addr)(struct rproc *rproc, const struct firmware *fw);
>  	unsigned long (*panic)(struct rproc *rproc);
>  	void (*coredump)(struct rproc *rproc);
> +	void (*release_fw)(struct rproc *rproc);
>  };
>  
>  /**
> 
> -- 
> 2.43.0
> 
