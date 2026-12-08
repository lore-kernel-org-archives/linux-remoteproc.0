Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742590;
	b=H4ts2KPdYagmf8ylmyK+7WlgRfEmbthi6BtKGTowlEC/Ionl07Y69QVbKvlp7vvBR/jt
	 ALsy2ZijFI5naevDSea3Gvk3iRk2S53vAcaBBLOb5qL/uxa/KiAHvU1Pg8IifYrzJnhwZ
	 tSxczbd9eDKFCqDSYGr4tu/riAkPODyweHQ6snCw0CG3NrLoyw15DpWQsx72F886GbW/a
	 1fqa1p2abTtZvH6lAaHYiPCUSAveiZjioc+wdfxppa5ALXDhm7JUFaO8QfN17la5BsC01
	 I8Ihez866WXHkNOOAtCf/0OTJf98kqJD+jRVxF05SD5zF40tLI0vU5ES7pazJtfpCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
	b=va+1uSesczd8dsM75gAS/f0/Nul8M24Ga5wFgDOqYfgLBtsO7XwtdWy8eTmp2INUXAtT
	 OGKP8DybcmziNBmY0/N17P5fXwEjvMrqOGXebIhAwKMuCxzvzOKpz2b31hVceRhWwTI6P
	 DBDvHosWGp6CjrcwjckTy2M4XzgTL1cONAXSBW4o519qAKkHE8AQkWiH/+XeK8CQ8aNbn
	 WQpuuqkDniXZ9774j1PnjdKO6ijFX5x+fCY+uoC/zM4qq1c+j6k4Q4W4v9dbOxpUNawIw
	 VLnKXEw1cagORFd0gHgccfQmeH33F+KlxfIPTk6AY07b/eqMtgoXk2UB7lweQXwO74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8JKlJAC;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96234606A32D
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 15:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96234606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8JKlJAC
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2645755a91.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 07:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796742589; x=1797347389; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
        b=w8JKlJACkAJ//zWpe5P1O1Cdx4JCtUHIr8Tb6zldBWrAkcaByEsYkczBeKq29iTvjA
         OpThe3HPZ1u6OK1e1hzsMtFX/dB8uml3bp3Hw+QMjCNoYM+88dVnZcF9UVXuCWqS+paR
         1T+0WpDoHjgeK0UJDjBhK7BOG/1Kakkn2wsY6g1SJGagJB2zaQekDpFj0PSn5j9P480I
         tzCAVBgEf00zuESZqESfzBwk67+YdPR/2AAe5//0OHo9ZvDLffbFNTAl6CA8j6wEZMWr
         JXXZnF+JqV0C5YrsXbuYPoDZziBfAC+hqQDrz76eYekrWwNZhDXjfLN9pacqUV+XvRQ3
         QgWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742589; x=1797347389;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gizBd0bNZLitM5OZwALzGPjEZ0cQ4neCXoxaslax5kQ=;
        b=xW4fOCTjwpbtmGnwBbiOr+/1g0qZursOMqL8J9GCaa5auesxsLelvWEqnqC71iuiJ/
         eqgVhIsjBQjut5ZMq75UocAo9C2n+NOV6Dfz3/sTUAVBrKZ+yuumfrZSchM0iJzOccht
         5cdz5RQNqMSf260YYcfAP7YorZS9ilnuDujcoL5GlHngFnTaESTX3cSjILCLes2adNhK
         4GcGYnP0aYblb2YoU4DEEW2OCqnsrK9lPAIagtY/cUvB7fmUc7yjr4NK2ewXqe7rRzfe
         NGpADKTuQYDM9PKVA+lihYqCZvXrSNcZkpJ6cPxOoZLuxnNGvDr24uT0m8J60EIP+d3U
         BYVA==
X-Forwarded-Encrypted: i=1; AL+hErFF7BKG05IgpZSxzwK2UzJZ3QWLjoJfGbnsQeLdML0U9yq5jduhEDrSRzDiApLj/IVJkYOyWrBD91St6O3rphwo@vger.kernel.org
X-Gm-Message-State: AB4q+uFK8zWl8UJCtuDWjjYvpI6rEJ7WClT2XVlxjs9Lm3k4RhTPmARH
	ydT+wN9r+BKTHil6XwnS7VoET0FcPAjffOfZSr4+MOLcJ7NAEC+4yp17R1F7rbk8smo=
X-Gm-Gg: AZFdTZffKD3zqc7SPBWpY7mXPmEJc1rHfbzoDYaHJTu2wy8TichANVMIONIh19mwFAL
	vZ5tkVoVomZN/V14uRGRXmfbnLLsM1Dj1MP1nvijy6++AAnHTymuqS6Uu+WyDVAghC4+AoE5RRH
	1waTXvS6YWNfR4C46Bj9LRDtV2kEjfqaIYyHJdnS2CjK3vAQXd6mBI/N3KTfW8K7AZq4Q/hmu5S
	Dk/VOFsFaFkqLv13rHxI7UvLgBj0S4+L9dyZrtXbfnxFPVy9UXboKJOKgH/3y6bfOy1p1/slpae
	EWUzBKEfDGFo8wPGw66Nw/W+85x7sBYpe+YI5DHk0qeqvNO9sbxW9Co4I9edfn5ii3dyJevDzWU
	glh5zdsxLl4vRRvGBLb6fHLo27vPG41bT615h7HObSgE0yTi06KjWM4AoKzsLhOhlIodB8IeLnQ
	u/eP5dlJB2p7HduBOh5WeZhEBfe0cHMvXMEflzABHhpOV/pi7xnSmMXNUV5fbc5NnKWxREXc3Mf
	Ufl4wHOFYEwGq3ZyJBlcR+SkqGcE5XM6/96+xQ2xEWTs8SJJPk4/IpdsYbq1+lNJIo4Jev8AtNJ
	O02FTXhG3ggkW1QqS7ECp+a/ggKTkQ==
X-Received: by 2002:a17:90b:3806:b0:3b3:af8e:ea8d with SMTP id 98e67ed59e1d1-3b5e064d510mr13315775a91.39.1796742588727;
        Tue, 08 Dec 2026 07:09:48 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce150ccc28fsm3628856a12.18.2026.12.08.07.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:09:48 -0800 (PST)
Date: Tue, 8 Dec 2026 09:09:46 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] remoteproc: core: Guard against a missing stop()
 in the attach unwind
Message-ID: <axgdukNX2yZ5cVt0@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-4-hyz3367@gmail.com>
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
In-Reply-To: <20261124071409.972-4-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:08PM +0800, Yonghao Zhang wrote:
> When the subdevice registration fails after a successful ops->attach(),
> __rproc_attach() unrolls with an unconditional ops->stop() call: an
> implementation without stop() turns that error path into a NULL
> dereference.
> 
> An attach-only implementation, such as commit 1168af40b1ad ("remoteproc:
> k3-r5: Add support for IPC-only mode for all R5Fs"), has no stop() and
> can reach that path.  Skip the rollback call when there is no stop():
> with nothing to roll the attach back with, the processor stays running
> and the failure is reported by the attach attempt itself.
> 
> Fixes: d848a4819d85 ("remoteproc: Introducing function rproc_attach()")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index e44b45510b4e..8c3fc85b8f04 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1357,7 +1357,10 @@ static int __rproc_attach(struct rproc *rproc)
>  	if (ret) {
>  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
>  			rproc->name, ret);
> -		goto stop_rproc;
> +		if (rproc->ops->stop)
> +			goto stop_rproc;
> +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);

Please remove this error message.

> +		goto unprepare_subdevices;
>  	}
>  
>  	rproc->state = RPROC_ATTACHED;
> -- 
> 2.34.1
> 
