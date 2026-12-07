Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657394;
	b=HmgNSAVRgVueCF5UfOIjhikBeBC1fqImMI+2I3Yu1LpvHh+lyvpvEp8jKJkQCSgnC6DL
	 hYutODcfXJTMsyzrRC1iJGaXChbteRn9eXCZuIAGsGJdMcmd7J2+qM25kBI0uukS9BrSq
	 DvMQdYSYAx+Rgc9X5sz5pgRFUBzvf5L8kCLEtxOxmc5vZKV+gQ8ddlyRfHrHT7qOBkEKr
	 pWG1A8QVoMc7Z5xC7Npes9+bU7XNq4EpYz435XiLh94dtpm8FiZXJbqI7nfJHkVqaNan7
	 21KaHbcCIuoY1iakGCq2O7/LbzJ92xjG1YITRFqetcIyCmm/IVZd5disXY8ZVoJO1HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
	b=e35sc4lQa1n0bUL/94pCo2k2pLb/bdi9CQz0CbN1jodJV2zhQvSdy2DSWHiiNWhzObMG
	 upfvkWKCf1kQallKZror1wINAo01cngi9cwFH1js1KKw/jmih/GAiIf2X3C0wlo3iJfil
	 hqgkq3r+/7qrYTlkFDzZcQQInoTzWixAHSg1/Q/NGWXTFAKmPuss84XFyryCgBtL/CI4c
	 /LzzSHkYdH579gFa6tMcIGo6FsQIDyLrRlftKml7hpfT4xoLPRRrPqscw9DIkg3YkzVha
	 abpYCUE2yKZTfo5M4o1Qm0BvwRPCI5G9KTstQflnBDW7sfo9UD4YxZZMA1vonXxXpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gooLH/u+";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9E9606A692
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 15:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9E9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gooLH/u+
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso23149155ad.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 07:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796657386; x=1797262186; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
        b=gooLH/u+8y1Rmn9vDpiRXjUCvrh8HhdOAVMr0cw4MD9kNyvpNBf/uhBBmf0U4xsqo6
         TKQD/uidYZV07PWv0eZeDX96MVv111cPVd8vZlAVulxgtGrrjNqBAo8C0uS2qBwR00TH
         HrPeSzKAAhwZoSWz3wqHneDiv05EfEh8UrIbwk5jPYKNiWZEdaaX/1Cu+RLmGWmyEh0H
         c9W69Qn/NB2fCEVJb0mE8uA1gBewhQagZt5Cbn/lEcaPbFkJ7sE/0VwGUvBXocQ60J50
         fu5cAIKnbrfmhfzyDF29BnsMKHcQeFQxObnaNfJLBRhkZ/p6i40glqC+CjFlk8O2YitH
         0H+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657386; x=1797262186;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
        b=SL1NQOKkRsVnC7WUJ/dpUcz32WEVgjOa4KLMYbY6fjpxCQaXSX2iL/VKE/ow2Udfkb
         ib188ayb0YJh5qSnAP8kdCYV/WKa96/1XwmKVWOZKZBgMgGpbH6ntl9/e5eOV0gV2fA8
         46/6KZCD1Gei+t6giYsnhlHYebIGexNfA8RnNzMKijx1rzUW8xqvF6oykTY9ddbpIbrT
         ux3EjjjpCDGdM86Czx1bi+TUqOiT82xYXId4ui/T7/iU/Y3NQzFnsmEZjMsVvDbFvMFH
         2/p0G3k+cNyHdpNQ5+qccdomBNZZZ9tQDKLEVkiyIQAzac3Od0pHVFUllzl6M4QWEIsB
         ECWA==
X-Forwarded-Encrypted: i=1; AL+hErG8XnBIIugKm0PQx60JyKlIM/Hh07VsGwI2GRGaAQa0Gu1WG6sKx9oHipGLLVn6HGyNRWgDOZGrRY9IM5eUbIQQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGfd8f5ZbajZnAJ/hR6MnRFoZkxtXxqTS4H+mmlSRDJnjxqi1eT
	udEUhpYOgKQuOeTiudHLhACVnKANxSBAQA8aUXfXuHDlXJWZZwgEAoL2USREYpAUX6fwOWS248M
	jZ7uB
X-Gm-Gg: AZFdTZcnr9OwwUeFeffxPxZ4L4vfZebrrqLuSivzdxHlIf/3DXNEJlES3HijzDK560F
	kF8SFeqC6asQj0a6Zcs6zggtsZIkj9f5PZA9k4EwJSPXJrOUHMb2RJT/TL7Mq0zMUHuDAex2Xse
	fwF2qmfU6Ez8X1qCmiku7k4zDKaQ57X5e2Bi4wlXPc2NHgJnAztIl5RssIxTwt72mGKaNnJTX8x
	I2v4qrNLq+g3qDUV5LI4LhCpL57tm9KRVaKFBjvbJTJ2VUJw9Wqp65oSKI+GenPv9/ZJKf1u66Q
	sm8LJN9Ap8l9MA89nHIxSMP+VkmbLFPCx0OxMDHFYGYV48rOo4LSUBAtDOmKo1vetbLUs7nsG6C
	9y+utqBe2ubk9Wg9cE985ritQzQL1lvV2ueXu+zJjNPHgPo//Q4J+RVZij0VxXqEWLnZwPIRLS4
	OEMUC5pv6WFAAF9qH2VFM8dFB8q5FN6QJ11vF4F9eppFnDF+Ib7o6uVi55k45N5X8tVEfLOPk13
	8lxdHtwLMkX8xe5dS2dw2oIs47QeDgNMtvlmjXcJUX4UbS4oJUqIaRpYZ0VPjNBHyG16w/gVuUW
	dfztJrsE2k34/aGuOkOGfclfyJDKLhE=
X-Received: by 2002:a17:903:11c7:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f197074f50mr103011805ad.3.1796657385622;
        Mon, 07 Dec 2026 07:29:45 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b830:fd4c:1e50:d4f7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm51259395ad.23.2026.12.07.07.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:29:45 -0800 (PST)
Date: Mon, 7 Dec 2026 09:29:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] remoteproc: core: Guard against a missing stop()
 in rproc_start()
Message-ID: <axbQ51BtHBg-JIGG@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-3-hyz3367@gmail.com>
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
In-Reply-To: <20261124071409.972-3-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:07PM +0800, Yonghao Zhang wrote:
> When the subdevice registration fails after a successful ops->start(),
> rproc_start() unrolls with an unconditional ops->stop() call: an
> implementation without stop() turns that error path into a NULL
> dereference, and there is no other way to undo a start once the
> processor is up.
> 
> Nothing rules that implementation out.  rproc_validate() checks the
> callbacks against the state a processor registers in: start() for
> an offline one, attach() for a detached one, which never look at
> stop(); the only written rule, Documentation/staging/remoteproc.rst
> ("Every remoteproc implementation should at least provide the ->start
> and ->stop handlers"), is a should the core does not enforce.  The
> in-tree implementations all provide both, or neither when they only
> attach (commit 1168af40b1ad ("remoteproc: k3-r5: Add support for
> IPC-only mode for all R5Fs")), so none of them can reach the call
> today.
> 
> Skip the rollback call when there is no stop(): with nothing to roll
> the start back with, the processor stays running and the failure is
> reported by the boot attempt itself.
> 
> Fixes: 7bdc9650f036 ("remoteproc: Introduce subdevices")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>

I have applied patch 1 and 2.  I will continue with patch 3 and 4 tomorrow.

Next time, I please write the changelogs yourself rather than using AI.
 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index b6fe74d34e5c..e44b45510b4e 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1310,7 +1310,10 @@ static int rproc_start(struct rproc *rproc, const struct firmware *fw)
>  	if (ret) {
>  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
>  			rproc->name, ret);
> -		goto stop_rproc;
> +		if (rproc->ops->stop)
> +			goto stop_rproc;
> +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);
> +		goto unprepare_subdevices;
>  	}
>  
>  	rproc->state = RPROC_RUNNING;
> -- 
> 2.34.1
> 
