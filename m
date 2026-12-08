Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743966;
	b=4aLiV9Gj5DZeGEXZF9HLSbDNpCw3EAOQyTM8akm9fl+FGmdQf+g0g6fB1ZhRrS2Tj7Xl
	 3yGrOLRKXX2r8Xm/iBx67UA8evVoAXpgUYJr1diCYHGz9qxt4qQvs8pK5flaUedjPNpK+
	 3GKh5wBvxMJ7VscNpocVmfcQz4G3ia2QYP+L9zU0rE5yvYQOjAe+N2qSVEghaQJXD0dqZ
	 2Y+8kTZW/Zx7iuSNC+GQxHRshRivbJgu1nUSIH2/TrGTLdNGTEkJUHZhlONS/xp4Xk/ZQ
	 XoWKuag+ZZLueMrOWWNUVvIHZgyHGR9PaVLyUW6XZZ7uaxoSpd61AcURODYQhC5wqiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
	b=wZvAuFBvp62qOoQT0q5hz+UOBlDW2/sa7e8D5ZpF/XgTIDuVtVv7FwBc7e1/l2IvFXPx
	 seh6yVobWxE+Cpmej93nyQYKvwbvNoNjvdWrfJWtWIOkeNkZQ4DjtXHYblB+nRuUb4Sga
	 AwnIGd431JybD+Rr+vJrUjwsZA6/emE8bO+zXMhvMEbeZSoHlPudoxJMkI9Cg2Zh7VSl8
	 O9dfZB2go3zBsxJRtokZ3fnu7fjl7thvI97HStnFwuSR7AFyot1bbnqslALmJEZLgUOj5
	 IbCm//5H/Azj7XbV9vS3GeVfZ8K8rE4HEl8EJH0FUescF5v8aOuugy7Eb66lGMEwxUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=htfmzvD6;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB63D606A31D
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 15:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB63D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=htfmzvD6
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso2111999a91.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 07:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796743964; x=1797348764; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
        b=htfmzvD64wMPUqoAkC+oLVYeqOVP8EGJFfZhzSpV3ysHXddXUu3KMnJoa5rG1Vxrty
         sVJlOqWKQgitvNJXxJMXInuND93KfMkFSPz6BJRImJ3DlGzJYPDKgZaBl0ZkHla0usZ4
         /cE3l2nvAFPYVX3UcXmc6yiKRm5SCuCRxAlOQcRunpFibAzIIiK1MCxYplGx9/02iAPL
         b6u5VsXLPq6hgyJWTGhZfai2lcgLTk41mAe1qwZg67wJxuFrKbG53Px9uMpUZTVR1EpX
         IrC2y00E37vINL4apLvIdjZPqRWeG4kKJmWStPl7ucfwdTrSzy8i7axT1QcXhth7XfTO
         UV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743964; x=1797348764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
        b=xBRJoKg/F8aK6Au/Tfg7bL5ftHEjo6qRkyWcPJ9tf2mhP2J939Ksb3pzcEwg/lmG5e
         7FHVPUZtGQ19zLq/582BdBkI8Uhy/0rg87d3YpJ/XcRKM3LnEMYA6/EsPcqxqXhbkXQH
         8OrRbvgQ1TTgvseLcRMvj/MHYAMq7AlJYVcJlqhyNALqMnFwuuJntt+JoiCA8cnCz3Mn
         3TRq3RFELQg+8iS+10+1YLuEXeZ7DWdP2KObivnXOa6tEMK7xIik4pFQZ2iQnq4WwEN8
         CPjZgyLhxEzskGscHzhzD1KmM7PPJ68xXmAoJU/HmGG1q2XcdLeNabdh96XPCZtIkL0E
         Zqxg==
X-Forwarded-Encrypted: i=1; AL+hErEF324ypVu5GuuUliWNWxentPguG9ssNxsiUleB8kBBD3R9BznVATfdzlKFOxaN81/xvtdRjyTi00A8PTqqIhhQ@vger.kernel.org
X-Gm-Message-State: AB4q+uH+gBg9A4MnxoMaFXF0fI4ijPAwTKBmwl2tGUVRMzBCGSt+4Vyz
	PlnK3Hzq5lWAmslN10mch6QbOfy1VSZDIjnf9Xz3b7h+gNXtMa1bwUJSImroayHCOYn/V4eKQtT
	MUKLg
X-Gm-Gg: AZFdTZcWfkBxRnPLigpkHyLdseFWzro2Nf2WEzc+ZSddgcKSpcDX8GFsLDKogNTv17S
	dwFUt0sz8xBEIMbDRgA5NJ+vcd2DOXku7vTgJMJEZQQ+XvUY3+pjUq2AFD5G5U8ZmhGtILo+ir1
	Um6V7VOVe3aupan9xzUt3CTvoRDAYeiZKIWqBfH0GfE1cgHE4oyR7thYAwa07JvZ5DeOxgesnsT
	lNgCLZfwOESPr0bedSUGDSkXPGNxneurMdx+HAoNmj6vEfJFF1fS06Od1CuOwJBOKi2rzOoBRhu
	gpFwQ/WqNKmgu+pF0f89Y88BmsIsxEouPjtFIvI2JQtFnPxLXS+Ey2g317im1ByfROo69BiavZe
	T1x9d+9EPvahoZ1xNo5c7udvjlq0K5S7Uy65sAECPaASp1ULQx9A/jRY/Una1NZbHl3+QUGm/jF
	sP1KX234dlZL5VU1oRdIYC/3PkzTi2Y7V2Ei5lRg36GQGyhuq0fRZIWPQTruISE6K6zjPq8e41K
	0vAZZQMcgraJ+dgL4uUeHGnQVpHugniG16quemxQxMMocqMQT8czpjcnwe75Fp1/xMKwd3p3Wpu
	S4qz0eOXGfpGfGrTayb3Zaq4tYSWsQ==
X-Received: by 2002:a17:90b:570d:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b5e0636a23mr13231134a91.29.1796743964054;
        Tue, 08 Dec 2026 07:32:44 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm4783374a91.9.2026.12.08.07.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:32:43 -0800 (PST)
Date: Tue, 8 Dec 2026 09:32:41 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
Message-ID: <axgjGXH-ZWPKKe7G@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com>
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
In-Reply-To: <20261124071409.972-5-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
> Release the resources on the failure paths of rproc_boot_recovery(),
> the same way rproc_shutdown() does, and void the power count in
> rproc_trigger_recovery() when a failed recovery leaves the processor
> offline or detached.
> 
> Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
>  1 file changed, 30 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index 8c3fc85b8f04..3e700c94110d 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
>  	if (ret < 0) {
>  		dev_err(dev, "request_firmware failed: %d\n", ret);
> -		return ret;
> +		goto clean_up_resources;
>  	}
>  
>  	/* boot the remote processor up again */
> @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  
>  	release_firmware(firmware_p);
>  
> +	if (ret < 0)
> +		goto clean_up_resources;
> +
> +	return 0;
> +
> +clean_up_resources:
> +	/*
> +	 * rproc_stop() has already switched the remote processor off;
> +	 * release the resources of the boot this recovery was trying to
> +	 * restore.
> +	 */
> +	rproc_resource_cleanup(rproc);
> +	/* release HW resources if needed */
> +	rproc_unprepare_device(rproc);
> +	rproc_disable_iommu(rproc);
> +	kfree(rproc->cached_table);
> +	rproc->cached_table = NULL;
> +	rproc->table_ptr = NULL;

I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
recover a remote processor that failed to recover properly.

>  	return ret;
>  }
>  
> @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
>  	else
>  		ret = rproc_boot_recovery(rproc);
>  
> +	/*
> +	 * A failed recovery leaves the remote processor offline or
> +	 * detached, where rproc_shutdown() cannot release the power
> +	 * references: void them.
> +	 */
> +	if (ret && (rproc->state == RPROC_OFFLINE ||
> +		    rproc->state == RPROC_DETACHED)) {
> +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> +		atomic_set(&rproc->power, 0);

There is a number of failure path in rproc_attach_recovery() and
rproc_boot_recovery() that will leave the remote processor in a CRASHED state.

Thanks,
Mathieu

> +	}
> +
>  unlock_mutex:
>  	mutex_unlock(&rproc->lock);
>  	return ret;
> -- 
> 2.34.1
> 
