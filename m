Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056324;
	b=D9hB88D1z0gEp98aOYHGrytRdBsHjPoMAH2e47IVruuyH0S+iYX0HVf5BlcQlK3HggI5
	 VgZ7LCnrdR77dAasKxXKlRcqIxbxQ0HxwKBlEZsYmyQUSEea5qXHXaWDwdr3VWvveZgKG
	 dXeqoknerDztli/IgD8PZua1lYsS4ec537Fj6G7r7YwQ6J/dywUf2RjnbZDPDJjnzAPfL
	 ikEabySrLmMUc5EBJZfh3PpjtRSMv3ZK7YzGMf2hglYqpkX2QGqapBvOb1iwa0a1R9Elv
	 u1pPUrmX06tQVY+DXuGPrmNjpAWtKJ7wJT99L15fMFPZf0JwR9rWo2fR+cX2fLGawKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cFKU1y1OWe+LNLr+YaRB0AV498oXIR99K/+LSMoaJbc=;
	b=JZ+2voK+C0ETDngDoYoxTAPk7K/jRfGwIZEHFQhUmmXqx3E8X/rVHVxBEuCWDmbeYDS1
	 kW40PPIFsgVY87eq7oyMvRsP35ZBg5JrB1pikIQ7+wYUxk2ze3ylHEENuaj3cSnyLfFPH
	 kxeeQfqLFoiyskfgfksMvzZsTllvyj25FOPEa2IZij8+ir3hVMVx4+Wn3uSmJNzJQIHTQ
	 pHACGcrZBkPEilbMaemT6XmB/HxoYnlyf2eIDKAKNXDJv12DbLxcLWMD9DFf37pHND3Z/
	 xMHhNRlP61CYCF/x3MDc1UJlHOgnvR2LM4cwlI2+DJjj9O0eclc5sDc4ljyIVdf5CRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IBewGlDL;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9666E606A32D
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 16:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9666E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IBewGlDL
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0458cc9easo83317415ad.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 08:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056323; x=1796661123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cFKU1y1OWe+LNLr+YaRB0AV498oXIR99K/+LSMoaJbc=;
        b=IBewGlDL8n4jbHRB9YjiGh7QxcaINi+ZpUihQUCQe5WYhRB3Z6BnV6MkP63d0Y2m9y
         jCiw6jWMRlYpVnvhc+a8XKsik16iLRtKb3vaJFeA8D05giZ9J8crtFsRhObhsiI9iHHd
         8DRJXmH9CuiLbnR/EmhQq3dhFxnbuu6EteToVzquuZkyxFyNtgMOC2MiRfyQGtJzm9sg
         XCkKcgWhJv+kFpp5+QxxIoyUC82EL/hJy3hZV5cAXuvk8H38si4yvRGc3iBTZrElKorY
         I1+Az3cJ7k+EqdFVsWnw97LsikDQaxWIbs+Rokx3nda3nWdu1cWkN5yGp3Cq1l0/qdFD
         gGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056323; x=1796661123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFKU1y1OWe+LNLr+YaRB0AV498oXIR99K/+LSMoaJbc=;
        b=myCF3LAbsVysHXOPoHqqYum2MF7lz1eAM0QmXdvcnspRdXpRqz/cDBJCXSBgzUB5FM
         sPqq6RgTd0Np3kkcHxiQrrbzhxiECO9nsf2nIvf8F6+ygonZX/i6pfsmr68zxBa6/fCI
         PggZIPh+BE4/ijKYWGTarnbD/BuhXX8oVSendD1SWdgjIUX0c6q8uS/A7IcGV0LrWszO
         4k+vgxxTia3im52EoLvHpEK/RCPCbLYJD3copas8T2LD2V9EoVxHnqkRTkyogIdjZH9y
         ZU2sYgOVKUIB5vUkopMf11F1nvboYbR0s74G5jnIKOFK3GWMpN8ee3F5hIsWCVl7nTVu
         hi/Q==
X-Forwarded-Encrypted: i=1; AL+hErHtngq2IOcH4BFxk4WLFW0fNgwkt6IoRSpRK1BquahcYmhP7OzG4ECc7C8PKP+v/v+lZUaXACBHQ4pfmHfiwLbx@vger.kernel.org
X-Gm-Message-State: APuU4Z8PrQ9anr5eyX7TucD5N8Q9OX9rE3LXFXrZlXP/UWUrtZ2HOWZc
	Btwn7PRuQcJskG6RgdVx0OO+g/ynW1LUmGQ87WwKCddrTTAF9smteExVi+RdntbROUg=
X-Gm-Gg: AZFdTZdXcaQEDVohOc0KraKWF90+cBLPfVMxHlxAKE+sh+A1Y1f/6J7IWmy3wPZK5fW
	ocIIdCmSMfTiNSWYyEa79xHEVrEDYAEynVMJZKF0mg87ooUj07/PxhcvjsXNt1ajrsDF1pqOqpy
	lyinDnbnyUMPaMYS8oezHEMAzlKI/2rEhyGzWD2woKFkUdn0z/ZKC0d8dUO2YHeHh9p6oQ4yGEC
	v4sP0WzhsQV8F+fe6pEj8b2M5JfsXl00r7e3b3DgZVuTJBaEyi+DZmmyJGqM6RYArWMrN6m1vzj
	DFZnekg7FpMyGtENPQHDNESc1ZJT0VY7puVFLzeO8TnhGbujvoO5tXL/idDgeo8ZcoSHFz6H5HQ
	Sa19Ngz2R7gpcPM1qcWkhdtlCgbkugTc+yL0axDFK+wBIQGzxFS1nV9UHacWegKp8kTIwASxPnv
	mPrxcbY8nMIT0hY/+vIww/PQQpY8DQD+gLX98TQu+I75TJfOfxdtTqod4HZreMN1SZr7zgO026V
	fTE2LehdJTCG15NbWnY/Mt3G0AolP7lJYCxdrFb0jRd0U/aRZrS/M0J6+u9dRypAGUp+zRXPDw7
	yY8eCPzAUl94QCmUJglvuOlnsVHShnmi
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr350467835ad.2.1796056322543;
        Mon, 30 Nov 2026 08:32:02 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:c67b:8f68:1819:dc4b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84425sm171171885ad.6.2026.11.30.08.32.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:02 -0800 (PST)
Date: Mon, 30 Nov 2026 10:32:00 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: shyckless@gmail.com
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] remoteproc: omap: Fix cleanup after timer start failure
Message-ID: <aw2lANZrMmYdyh6q@p14s>
References: <20261118-omap-rproc-v1-1-c2824060fd10@gmail.com>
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
In-Reply-To: <20261118-omap-rproc-v1-1-c2824060fd10@gmail.com>

On Wed, Nov 18, 2026 at 03:38:25PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> When omap_rproc_start_timer() fails in omap_rproc_enable_timers(), the
> error handling has three problems.
> 
> First, the stop loop also stops the timer that failed to start:
> 
> 	while (i >= 0) {
> 		omap_rproc_stop_timer(&timers[i]);
> 		i--;
> 	}
> 
> omap_dm_timer_start() drops its runtime PM reference when
> pm_runtime_resume_and_get() fails, so stopping that timer calls
> pm_runtime_put_sync() once more than it should.
> 
> Second, the loop leaves i at -1 and then jumps to put_node, which falls
> through to free_timers:
> 
> 	while (i--) {
> 		...
> 		omap_rproc_release_timer(&timers[i]);
> 
> With i == -1 the condition is true and the first iteration uses
> timers[-2]. The loop then keeps going through negative indexes.
> 
> Third, when configure is true, put_node puts np again. The parse loop
> already put every node it got, and np still points at the last one, so
> that reference is dropped twice.
> 
> Only stop the timers that were started. On resume (configure == false)
> return the error and keep the timers: they still belong to the driver
> and are released later by omap_rproc_disable_timers(rproc, true). On the
> first start (configure == true) release all the timers that were set up
> and skip put_node, since no node reference is held at this point.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: e28edc571925 ("remoteproc/omap: Request a timer(s) for remoteproc usage")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm with clang (W=1, no new warnings). I don't have
> the hardware, so the failure path hasn't been run.
> ---
>  drivers/remoteproc/omap_remoteproc.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>

Applied.

Thanks,
Mathieu
 
> diff --git a/drivers/remoteproc/omap_remoteproc.c b/drivers/remoteproc/omap_remoteproc.c
> index f52a531877ae..d50f2e993c4e 100644
> --- a/drivers/remoteproc/omap_remoteproc.c
> +++ b/drivers/remoteproc/omap_remoteproc.c
> @@ -418,11 +418,14 @@ static int omap_rproc_enable_timers(struct rproc *rproc, bool configure)
>  		}
>  	}
>  	if (ret) {
> -		while (i >= 0) {
> +		while (i--)
>  			omap_rproc_stop_timer(&timers[i]);
> -			i--;
> -		}
> -		goto put_node;
> +
> +		if (!configure)
> +			return ret;
> +
> +		i = num_timers;
> +		goto free_timers;
>  	}
>  	return 0;
>  
> 
> 
> 
> 
