Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651400;
	b=BfbcMtuFsLKUcOQnPRLw192v0y1THlhfRqr06XUWB4Hc326CMsLpz09xZRlfphRSG+lB
	 MA+6E7FWyJyyBKghK+bcQx8UvMH1MraKd4ZRLzjJLW49YaBcx3RYnljOgXH/yXTz5T13m
	 gzQlQWTuZB4Paf9eHzhnW/puCP7g34P7YM49+2O/1JlLyJ/gKTga1NYqcoTsRjajWLwRE
	 HXi3ctr8dDM1u28TXPS1tB2Ky2h2LY5/ngfixaDBZu4mNndkeuKPer7sIy0ml4A38zLhQ
	 3wBg19wLq3ueLzL2/x5+3+y8ikpj/L+o2U6ihiWT2sRbTu/l2gtMmZBA3QtwOCrbSGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651400;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=TnRSTyNWOB0BApibynaUvt2+Qj7tWaPQnFTPJoG6NbY=;
	b=uXTqaUBHI8/X38c5St77F3b2/RbrjwozCtMP4ZaPr074mxD2Jaw/5zyHzlC/QCAA08Uf
	 OBf8+ktoVv4VSCYWL0s6Ps6xCdVjps/IiScH7+im/GDXsrLXGt6vIcrxiDVRA7cVUABwy
	 XN/dbpJJ3MQpSGybKM8LDJGCSNnmKKr1D7B9IpU7ae51adUJu1/CsodlTL8ptLK3u6J+T
	 FelD/D2TK1LKLrYZPqKL6TCUlIsrm/BzMRz96iPem15005zT6zkZoiHlryVKgALpgkBAi
	 DN01j/cyUv4YBRGG0LD7kmoWCOd84/SjUJ2w9Xc4puH1uKQHtnPFnO+XRY7JA5QV98A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Z8vgYcVj;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=E4uAqSkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF507606A31D;
	Mon,  7 Dec 2026 13:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF507606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Z8vgYcVj;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=E4uAqSkI
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796651398;
	 b=er0HCwkSrkmx+gLdHkAonEk9VTEL4YLp7UPcb0q4IZEWg1zc8L+tgL/B0QXugK1XUEhOJNLRsI
	  ArkVIE1n5i3knGdogjPuxC5FUyZMoluobtxgygj0CZux8o+U8akrUgQsdVbZzQbFBM03phV4yV
	  2kkg3lSQOmON1/hURe82y4I5N2onuboutapn7zSK+mVCMn1gu4PxxgS6YdGd8r9dbEvAcX2VFK
	  Ov+GMX0gXI0jX169MWy4DyyIp+tzVOecXnBRGAgCAm4jsLNaAEjf6PMv44ahsYi7sS0WS9HjcK
	  NZnOpc19IyZx2db1Qi76eTNRCZAxmqVEkCRXi5ZqtMo2iQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796651398;
	bh=8feB74M5yZ0TdxgeqGQSWrG/1balFJARGLmI/3C8OPk=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=gkNO4Y7eZAaeUkdI1g94aEpSeEDVmP4Ewpil0Zh4l6cRYlwO2Jgah3onwTvpaLTg5LcWQCgiWR
	  AiZtj0afEOprfc+QvNqZJOTy6R87lOmm4XngQs9yHIU3YOnQ/DbkC1vm3hyfIeJKjHv1EUVIZC
	  xmSwBbRwHWZuYNZruAoA+inIjQmd2FWzbud/7rqr+euud58G20hcA6RvAyWSpcodI0e1IR8e7t
	  V7d2UwIyNcZdS69EZaMteBM9JSAA/YpN3VEj6/xHzd28Id00KxMwpOSzd3YOW8hG0XQm3MWKTV
	  CIcPoAWGSTqoPFrmzTIGdUeH5GZciPvZfuG8QpG9LiU7yQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=TnRSTyNWOB0BApibynaUvt2+Qj7tWaPQnFTPJoG6NbY=; b=Z8vgYcVjQLAX4DlF5Il3LBxWVp
	glG54gImDL48Vwi3WYz7NwNY5QCcAzzvp/8trB3QEqGNcyH9FZ3YKYrwu8cn7221KsUhuoddVzUkE
	GtNIQB5aVPCWNweCYyV9d9HqOHgKHEPCDyJDyVJRaV/xopB1xZnZTWc1dPLLeuB5wl4s=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xaZ6E-00000005I7t-0eeF;
	Mon, 07 Dec 2026 13:49:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=TnRSTyNWOB0BApibynaUvt2+Qj7tWaPQnFTPJoG6NbY=; b=E4uAqSkIzn3MT3t+zGNan1Eng8
	ZnbKslBLWi5Cv6UJtRpJEpGUhGgg2a9gqKSpWlxfFQP/ErOwC0YmZJW9UPflJZXrUZk0MIODzgycO
	JrG3a+S8z9wCsZZfXmVN+yUe60fF2keEruUj4KkYNwHHNei2c6+yD+mq7lm2elmN2YsA=;
Received: from [79.28.115.6] (port=59291 helo=[10.0.0.1])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xaZ69-0000000086F-1mLW;
	Mon, 07 Dec 2026 13:49:45 +0000
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/1] remoteproc: k3: Merge ti_sci_dev and
 ti_sci_proc abstraction
From: Francesco Valla <francesco@valla.it>
To: Siddharth Karanam <sid9.karanam@gmail.com>
Cc: andersson@kernel.org, mathieu.poirier@linaro.org, 
 linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org
In-Reply-To: <20261120060231.11033-2-sid9.karanam@gmail.com>
References: <20261120060231.11033-1-sid9.karanam@gmail.com>
 <20261120060231.11033-2-sid9.karanam@gmail.com>
Date: Mon, 07 Dec 2026 14:49:36 +0100
Message-Id: <179665137644.333420.8692419560928446603.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=27687; i=francesco@valla.it;
 h=from:subject:message-id; bh=8feB74M5yZ0TdxgeqGQSWrG/1balFJARGLmI/3C8OPk=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNliO0uEBTxi1RsUsjr2rc7601PxPv7tYcYAQd033V6lu
 pHH7Ls7SlkYxLgYZMUUWULW3bi3Z675t7QNjI9g5rAygQxh4OIUgIkU/WdkeFR38/bjE0vktTY5
 drOda0yfb/tH0lNTVHQ7b23ogr+FgowMlzT/pR1vYpmbU+NpUGo83Xb3wVkT1m/8JDL/0NcXH/Z
 PYAYA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: f35fdab943018d75101e499a0455b666
X-AntiAbuse: ID - f35fdab943018d75101e499a0455b666
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xaZ6E-00000005I7t-0eeF-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

> The goal of the patch is to maintain a single source
> of origin for all ti_sci_dev/proc_ops call sites. Any stray calls
> to dev_ops/proc_ops function pointer members in driver code should
> eventually be abstracted through this header (ti_sci_ctrl.h).
> 
> In the future we could switch to pm runtime calls.
> 
> Signed-off-by: Siddharth Karanam <sid9.karanam@gmail.com>
>
> diff --git a/drivers/remoteproc/ti_k3_common.c b/drivers/remoteproc/ti_k3_common.c
> index 4b6da3363f6c..2526588853ba 100644
> --- a/drivers/remoteproc/ti_k3_common.c
> +++ b/drivers/remoteproc/ti_k3_common.c
> @@ -32,7 +32,7 @@
>  
>  #include "omap_remoteproc.h"
>  #include "remoteproc_internal.h"
> -#include "ti_sci_proc.h"
> +#include "ti_sci_ctrl.h"
>  #include "ti_k3_common.h"
>  
>  /**
> @@ -114,8 +114,7 @@ int k3_rproc_reset(struct k3_rproc *kproc)
>  		if (ret)
>  			dev_err(dev, "local-reset assert failed (%pe)\n", ERR_PTR(ret));
>  	} else {
> -		ret = kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -							    kproc->ti_sci_id);
> +		ret = ti_sci_ctrl_dev_put_device(kproc->tsc);
>  		if (ret)
>  			dev_err(dev, "module-reset assert failed (%pe)\n", ERR_PTR(ret));
>  	}
> @@ -134,13 +133,11 @@ int k3_rproc_release(struct k3_rproc *kproc)
>  		ret = reset_control_deassert(kproc->reset);
>  		if (ret) {
>  			dev_err(dev, "local-reset deassert failed, (%pe)\n", ERR_PTR(ret));
> -			if (kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -								  kproc->ti_sci_id))
> +			if (ti_sci_ctrl_dev_put_device(kproc->tsc))
>  				dev_warn(dev, "module-reset assert back failed\n");
>  		}
>  	} else {
> -		ret = kproc->ti_sci->ops.dev_ops.get_device(kproc->ti_sci,
> -							    kproc->ti_sci_id);
> +		ret = ti_sci_ctrl_dev_get_device(kproc->tsc);
>  		if (ret)
>  			dev_err(dev, "module-reset deassert failed (%pe)\n", ERR_PTR(ret));
>  	}
> @@ -217,8 +214,7 @@ int k3_rproc_prepare(struct rproc *rproc)
>  		}
>  	}
>  
> -	ret = kproc->ti_sci->ops.dev_ops.get_device(kproc->ti_sci,
> -						    kproc->ti_sci_id);
> +	ret = ti_sci_ctrl_dev_get_device(kproc->tsc);
>  	if (ret) {
>  		dev_err(dev, "could not deassert module-reset for internal RAM loading\n");
>  		return ret;
> @@ -247,8 +243,7 @@ int k3_rproc_unprepare(struct rproc *rproc)
>  	if (rproc->state == RPROC_DETACHED)
>  		return 0;
>  
> -	ret = kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -						    kproc->ti_sci_id);
> +	ret = ti_sci_ctrl_dev_put_device(kproc->tsc);
>  	if (ret) {
>  		dev_err(dev, "module-reset assert failed\n");
>  		return ret;
> @@ -526,9 +521,9 @@ EXPORT_SYMBOL_GPL(k3_reserved_mem_init);
>  
>  void k3_release_tsp(void *data)
>  {
> -	struct ti_sci_proc *tsp = data;
> +	struct ti_sci_ctrl *tsc = data;
>  
> -	ti_sci_proc_release(tsp);
> +	ti_sci_ctrl_proc_release(tsc);
>  }
>  EXPORT_SYMBOL_GPL(k3_release_tsp);
>  
> diff --git a/drivers/remoteproc/ti_k3_common.h b/drivers/remoteproc/ti_k3_common.h
> index c8430e42225f..16ec62ee064e 100644
> --- a/drivers/remoteproc/ti_k3_common.h
> +++ b/drivers/remoteproc/ti_k3_common.h
> @@ -75,9 +75,8 @@ struct k3_rproc_dev_data {
>   * @num_rmems: number of reserved memory regions
>   * @reset: reset control handle
>   * @data: pointer to DSP-specific device data
> - * @tsp: TI-SCI processor control handle
> + * @tsc: TI-SCI control handle
>   * @ti_sci: TI-SCI handle
> - * @ti_sci_id: TI-SCI device identifier
>   * @mbox: mailbox channel handle
>   * @client: mailbox client to request the mailbox channel
>   * @priv: void pointer to carry any private data
> @@ -91,9 +90,8 @@ struct k3_rproc {
>  	int num_rmems;
>  	struct reset_control *reset;
>  	const struct k3_rproc_dev_data *data;
> -	struct ti_sci_proc *tsp;
> +	struct ti_sci_ctrl *tsc;
>  	const struct ti_sci_handle *ti_sci;
> -	u32 ti_sci_id;
>  	struct mbox_chan *mbox;
>  	struct mbox_client client;
>  	void *priv;
> diff --git a/drivers/remoteproc/ti_k3_dsp_remoteproc.c b/drivers/remoteproc/ti_k3_dsp_remoteproc.c
> index 6582c7404e54..8216b2ab829e 100644
> --- a/drivers/remoteproc/ti_k3_dsp_remoteproc.c
> +++ b/drivers/remoteproc/ti_k3_dsp_remoteproc.c
> @@ -16,7 +16,7 @@
>  
>  #include "omap_remoteproc.h"
>  #include "remoteproc_internal.h"
> -#include "ti_sci_proc.h"
> +#include "ti_sci_ctrl.h"
>  #include "ti_k3_common.h"
>  
>  /*
> @@ -41,7 +41,7 @@ static int k3_dsp_rproc_start(struct rproc *rproc)
>  	}
>  
>  	dev_dbg(dev, "booting DSP core using boot addr = 0x%x\n", boot_addr);
> -	ret = ti_sci_proc_set_config(kproc->tsp, boot_addr, 0, 0);
> +	ret = ti_sci_ctrl_proc_set_config(kproc->tsc, boot_addr, 0, 0);
>  	if (ret)
>  		return ret;
>  
> @@ -107,26 +107,22 @@ static int k3_dsp_rproc_probe(struct platform_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(kproc->ti_sci),
>  				     "failed to get ti-sci handle\n");
>  
> -	ret = of_property_read_u32(np, "ti,sci-dev-id", &kproc->ti_sci_id);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "missing 'ti,sci-dev-id' property\n");
> -
>  	kproc->reset = devm_reset_control_get_exclusive(dev, NULL);
>  	if (IS_ERR(kproc->reset))
>  		return dev_err_probe(dev, PTR_ERR(kproc->reset),
>  				     "failed to get reset\n");
>  
> -	kproc->tsp = ti_sci_proc_of_get_tsp(dev, kproc->ti_sci);
> -	if (IS_ERR(kproc->tsp))
> -		return dev_err_probe(dev, PTR_ERR(kproc->tsp),
> -				     "failed to construct ti-sci proc control\n");
> +	kproc->tsc = ti_sci_ctrl_of_get(dev, kproc->ti_sci);
> +	if (IS_ERR(kproc->tsc))
> +		return dev_err_probe(dev, PTR_ERR(kproc->tsc),
> +				     "failed to get construct ti-sci control\n");
>  
> -	ret = ti_sci_proc_request(kproc->tsp);
> +	ret = ti_sci_ctrl_proc_request(kproc->tsc);
>  	if (ret < 0) {
> -		dev_err_probe(dev, ret, "ti_sci_proc_request failed\n");
> +		dev_err_probe(dev, ret, "ti_sci_ctrl_proc_request failed\n");
>  		return ret;
>  	}
> -	ret = devm_add_action_or_reset(dev, k3_release_tsp, kproc->tsp);
> +	ret = devm_add_action_or_reset(dev, k3_release_tsp, kproc->tsc);
>  	if (ret)
>  		return ret;
>  
> @@ -138,8 +134,7 @@ static int k3_dsp_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "reserved memory init failed\n");
>  
> -	ret = kproc->ti_sci->ops.dev_ops.is_on(kproc->ti_sci, kproc->ti_sci_id,
> -					       NULL, &p_state);
> +	ret = ti_sci_ctrl_dev_is_on(kproc->tsc, NULL, &p_state);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to get initial state, mode cannot be determined\n");
>  
> diff --git a/drivers/remoteproc/ti_k3_m4_remoteproc.c b/drivers/remoteproc/ti_k3_m4_remoteproc.c
> index 4c46f4a256a9..9e56acc2205e 100644
> --- a/drivers/remoteproc/ti_k3_m4_remoteproc.c
> +++ b/drivers/remoteproc/ti_k3_m4_remoteproc.c
> @@ -16,7 +16,7 @@
>  
>  #include "omap_remoteproc.h"
>  #include "remoteproc_internal.h"
> -#include "ti_sci_proc.h"
> +#include "ti_sci_ctrl.h"
>  #include "ti_k3_common.h"
>  
>  static const struct rproc_ops k3_m4_rproc_ops = {
> @@ -68,23 +68,19 @@ static int k3_m4_rproc_probe(struct platform_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(kproc->ti_sci),
>  				     "failed to get ti-sci handle\n");
>  
> -	ret = of_property_read_u32(dev->of_node, "ti,sci-dev-id", &kproc->ti_sci_id);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "missing 'ti,sci-dev-id' property\n");
> -
>  	kproc->reset = devm_reset_control_get_exclusive(dev, NULL);
>  	if (IS_ERR(kproc->reset))
>  		return dev_err_probe(dev, PTR_ERR(kproc->reset), "failed to get reset\n");
>  
> -	kproc->tsp = ti_sci_proc_of_get_tsp(dev, kproc->ti_sci);
> -	if (IS_ERR(kproc->tsp))
> -		return dev_err_probe(dev, PTR_ERR(kproc->tsp),
> -				     "failed to construct ti-sci proc control\n");
> +	kproc->tsc = ti_sci_ctrl_of_get(dev, kproc->ti_sci);
> +	if (IS_ERR(kproc->tsc))
> +		return dev_err_probe(dev, PTR_ERR(kproc->tsc),
> +				     "failed to construct ti-sci control\n");
>  
> -	ret = ti_sci_proc_request(kproc->tsp);
> +	ret = ti_sci_ctrl_proc_request(kproc->tsc);
>  	if (ret < 0)
> -		return dev_err_probe(dev, ret, "ti_sci_proc_request failed\n");
> -	ret = devm_add_action_or_reset(dev, k3_release_tsp, kproc->tsp);
> +		return dev_err_probe(dev, ret, "ti_sci_ctrl_proc_request failed\n");
> +	ret = devm_add_action_or_reset(dev, k3_release_tsp, kproc->tsc);
>  	if (ret)
>  		return ret;
>  
> @@ -96,8 +92,7 @@ static int k3_m4_rproc_probe(struct platform_device *pdev)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "reserved memory init failed\n");
>  
> -	ret = kproc->ti_sci->ops.dev_ops.is_on(kproc->ti_sci, kproc->ti_sci_id,
> -					       &r_state, &p_state);
> +	ret = ti_sci_ctrl_dev_is_on(kproc->tsc, &r_state, &p_state);
>  	if (ret)
>  		return dev_err_probe(dev, ret,
>  				     "failed to get initial state, mode cannot be determined\n");
> diff --git a/drivers/remoteproc/ti_k3_r5_remoteproc.c b/drivers/remoteproc/ti_k3_r5_remoteproc.c
> index d7d9756afed0..d92816dd4bf1 100644
> --- a/drivers/remoteproc/ti_k3_r5_remoteproc.c
> +++ b/drivers/remoteproc/ti_k3_r5_remoteproc.c
> @@ -20,7 +20,7 @@
>  
>  #include "omap_remoteproc.h"
>  #include "remoteproc_internal.h"
> -#include "ti_sci_proc.h"
> +#include "ti_sci_ctrl.h"
>  #include "ti_k3_common.h"
>  
>  /* This address can either be for ATCM or BTCM with the other at address 0x0 */
> @@ -135,8 +135,7 @@ static int k3_r5_split_reset(struct k3_rproc *kproc)
>  		return ret;
>  	}
>  
> -	ret = kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -						    kproc->ti_sci_id);
> +	ret = ti_sci_ctrl_dev_put_device(kproc->tsc);
>  	if (ret) {
>  		dev_err(kproc->dev, "module-reset assert failed, ret = %d\n",
>  			ret);
> @@ -151,8 +150,7 @@ static int k3_r5_split_release(struct k3_rproc *kproc)
>  {
>  	int ret;
>  
> -	ret = kproc->ti_sci->ops.dev_ops.get_device(kproc->ti_sci,
> -						    kproc->ti_sci_id);
> +	ret = ti_sci_ctrl_dev_get_device(kproc->tsc);
>  	if (ret) {
>  		dev_err(kproc->dev, "module-reset deassert failed, ret = %d\n",
>  			ret);
> @@ -163,8 +161,7 @@ static int k3_r5_split_release(struct k3_rproc *kproc)
>  	if (ret) {
>  		dev_err(kproc->dev, "local-reset deassert failed, ret = %d\n",
>  			ret);
> -		if (kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -							  kproc->ti_sci_id))
> +		if (ti_sci_ctrl_dev_put_device(kproc->tsc))
>  			dev_warn(kproc->dev, "module-reset assert back failed\n");
>  	}
>  
> @@ -191,8 +188,7 @@ static int k3_r5_lockstep_reset(struct k3_r5_cluster *cluster)
>  	/* disable PSC modules on all applicable cores */
>  	list_for_each_entry(core, &cluster->cores, elem) {
>  		kproc = core->kproc;
> -		ret = kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -							    kproc->ti_sci_id);
> +		ret = ti_sci_ctrl_dev_put_device(kproc->tsc);
>  		if (ret) {
>  			dev_err(core->dev, "module-reset assert failed, ret = %d\n",
>  				ret);
> @@ -205,8 +201,7 @@ static int k3_r5_lockstep_reset(struct k3_r5_cluster *cluster)
>  unroll_module_reset:
>  	list_for_each_entry_continue_reverse(core, &cluster->cores, elem) {
>  		kproc = core->kproc;
> -		if (kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -							  kproc->ti_sci_id))
> +		if (ti_sci_ctrl_dev_put_device(kproc->tsc))
>  			dev_warn(core->dev, "module-reset assert back failed\n");
>  	}
>  	core = list_last_entry(&cluster->cores, struct k3_r5_core, elem);
> @@ -228,8 +223,7 @@ static int k3_r5_lockstep_release(struct k3_r5_cluster *cluster)
>  	/* enable PSC modules on all applicable cores */
>  	list_for_each_entry_reverse(core, &cluster->cores, elem) {
>  		kproc = core->kproc;
> -		ret = kproc->ti_sci->ops.dev_ops.get_device(kproc->ti_sci,
> -							    kproc->ti_sci_id);
> +		ret = ti_sci_ctrl_dev_get_device(kproc->tsc);
>  		if (ret) {
>  			dev_err(core->dev, "module-reset deassert failed, ret = %d\n",
>  				ret);
> @@ -259,8 +253,7 @@ static int k3_r5_lockstep_release(struct k3_r5_cluster *cluster)
>  unroll_module_reset:
>  	list_for_each_entry_from(core, &cluster->cores, elem) {
>  		kproc = core->kproc;
> -		if (kproc->ti_sci->ops.dev_ops.put_device(kproc->ti_sci,
> -							  kproc->ti_sci_id))
> +		if (ti_sci_ctrl_dev_put_device(kproc->tsc))
>  			dev_warn(core->dev, "module-reset assert back failed\n");
>  	}
>  
> @@ -269,13 +262,13 @@ static int k3_r5_lockstep_release(struct k3_r5_cluster *cluster)
>  
>  static inline int k3_r5_core_halt(struct k3_rproc *kproc)
>  {
> -	return ti_sci_proc_set_control(kproc->tsp,
> +	return ti_sci_ctrl_proc_set_control(kproc->tsc,
>  				       PROC_BOOT_CTRL_FLAG_R5_CORE_HALT, 0);

Nit: align arguments to parentheses here.

>  }
>  
>  static inline int k3_r5_core_run(struct k3_rproc *kproc)
>  {
> -	return ti_sci_proc_set_control(kproc->tsp,
> +	return ti_sci_ctrl_proc_set_control(kproc->tsc,
>  				       0, PROC_BOOT_CTRL_FLAG_R5_CORE_HALT);

Nit: and here.

>  }
>  
> @@ -329,7 +322,7 @@ static int k3_r5_rproc_prepare(struct rproc *rproc)
>  		}
>  	}
>  
> -	ret = ti_sci_proc_get_status(kproc->tsp, &boot_vec, &cfg, &ctrl, &stat);
> +	ret = ti_sci_ctrl_proc_get_status(kproc->tsc, &boot_vec, &cfg, &ctrl, &stat);
>  	if (ret < 0)
>  		return ret;
>  	mem_init_dis = !!(cfg & PROC_BOOT_CFG_FLAG_R5_MEM_INIT_DIS);
> @@ -470,7 +463,7 @@ static int k3_r5_rproc_start(struct rproc *rproc)
>  	dev_dbg(dev, "booting R5F core using boot addr = 0x%x\n", boot_addr);
>  
>  	/* boot vector need not be programmed for Core1 in LockStep mode */
> -	ret = ti_sci_proc_set_config(kproc->tsp, boot_addr, 0, 0);
> +	ret = ti_sci_ctrl_proc_set_config(kproc->tsc, boot_addr, 0, 0);
>  	if (ret)
>  		return ret;
>  
> @@ -613,7 +606,7 @@ static const struct rproc_ops k3_r5_rproc_ops = {
>   * by the System Processor.
>   *
>   * This function is used to pre-configure these settings for each R5F core, and
> - * the configuration is all done through various ti_sci_proc functions that
> + * the configuration is all done through various ti_sci_ctrl functions that
>   * communicate with the System Processor. The function also ensures that both
>   * the cores are halted before the .prepare() step.
>   *
> @@ -655,8 +648,8 @@ static int k3_r5_rproc_configure(struct k3_rproc *kproc)
>  		core = kproc->priv;
>  	}
>  
> -	ret = ti_sci_proc_get_status(core->kproc->tsp, &boot_vec, &cfg, &ctrl,
> -				     &stat);
> +	ret = ti_sci_ctrl_proc_get_status(core->kproc->tsc, &boot_vec, &cfg, &ctrl,
> +					  &stat);
>  	if (ret < 0)
>  		return ret;
>  
> @@ -733,23 +726,23 @@ static int k3_r5_rproc_configure(struct k3_rproc *kproc)
>  				clr_cfg &= ~PROC_BOOT_CFG_FLAG_R5_LOCKSTEP;
>  				clr_cfg &= ~PROC_BOOT_CFG_FLAG_R5_TEINIT;
>  			}
> -			ret = ti_sci_proc_set_config(temp->kproc->tsp, boot_vec,
> -						     set_cfg, clr_cfg);
> +			ret = ti_sci_ctrl_proc_set_config(temp->kproc->tsc, boot_vec,
> +							  set_cfg, clr_cfg);
>  			if (ret)
>  				goto out;
>  		}
>  
>  		set_cfg = PROC_BOOT_CFG_FLAG_R5_LOCKSTEP;
>  		clr_cfg = 0;
> -		ret = ti_sci_proc_set_config(core->kproc->tsp, boot_vec,
> -					     set_cfg, clr_cfg);
> +		ret = ti_sci_ctrl_proc_set_config(core->kproc->tsc, boot_vec,
> +						  set_cfg, clr_cfg);
>  	} else {
>  		ret = k3_r5_core_halt(core->kproc);
>  		if (ret)
>  			goto out;
>  
> -		ret = ti_sci_proc_set_config(core->kproc->tsp, boot_vec,
> -					     set_cfg, clr_cfg);
> +		ret = ti_sci_ctrl_proc_set_config(core->kproc->tsc, boot_vec,
> +						  set_cfg, clr_cfg);
>  	}
>  
>  out:
> @@ -822,8 +815,7 @@ static int k3_r5_rproc_configure_mode(struct k3_rproc *kproc)
>  
>  	core0 = list_first_entry(&cluster->cores, struct k3_r5_core, elem);
>  
> -	ret = kproc->ti_sci->ops.dev_ops.is_on(kproc->ti_sci, kproc->ti_sci_id,
> -					       &r_state, &c_state);
> +	ret = ti_sci_ctrl_dev_is_on(kproc->tsc, &r_state, &c_state);
>  	if (ret) {
>  		dev_err(cdev, "failed to get initial state, mode cannot be determined, ret = %d\n",
>  			ret);
> @@ -847,8 +839,8 @@ static int k3_r5_rproc_configure_mode(struct k3_rproc *kproc)
>  	 */
>  	core->released_from_reset = c_state;
>  
> -	ret = ti_sci_proc_get_status(kproc->tsp, &boot_vec, &cfg, &ctrl,
> -				     &stat);
> +	ret = ti_sci_ctrl_proc_get_status(kproc->tsc, &boot_vec, &cfg, &ctrl,
> +					  &stat);
>  	if (ret < 0) {
>  		dev_err(cdev, "failed to get initial processor status, ret = %d\n",
>  			ret);
> @@ -1066,12 +1058,6 @@ static int k3_r5_cluster_rproc_init(struct platform_device *pdev)
>  			goto out;
>  		}
>  
> -		ret = of_property_read_u32(np, "ti,sci-dev-id", &kproc->ti_sci_id);
> -		if (ret) {
> -			dev_err(cdev, "missing 'ti,sci-dev-id' property\n");
> -			goto out;
> -		}
> -
>  		kproc->reset = devm_reset_control_get_exclusive(cdev, NULL);
>  		if (IS_ERR(kproc->reset)) {
>  			ret = dev_err_probe(cdev, PTR_ERR(kproc->reset),
> @@ -1079,10 +1065,10 @@ static int k3_r5_cluster_rproc_init(struct platform_device *pdev)
>  			goto out;
>  		}
>  
> -		kproc->tsp = ti_sci_proc_of_get_tsp(cdev, kproc->ti_sci);
> -		if (IS_ERR(kproc->tsp)) {
> -			ret = dev_err_probe(cdev, PTR_ERR(kproc->tsp),
> -					    "failed to construct ti-sci proc control\n");
> +		kproc->tsc = ti_sci_ctrl_of_get(cdev, kproc->ti_sci);
> +		if (IS_ERR(kproc->tsc)) {
> +			ret = dev_err_probe(cdev, PTR_ERR(kproc->tsc),
> +					    "failed to construct ti-sci control\n");
>  			goto out;
>  		}
>  
> @@ -1093,13 +1079,13 @@ static int k3_r5_cluster_rproc_init(struct platform_device *pdev)
>  			goto out;
>  		}
>  
> -		ret = ti_sci_proc_request(kproc->tsp);
> +		ret = ti_sci_ctrl_proc_request(kproc->tsc);
>  		if (ret < 0) {
> -			dev_err(cdev, "ti_sci_proc_request failed, ret = %d\n", ret);
> +			dev_err(cdev, "ti_sci_ctrl_proc_request failed, ret = %d\n", ret);
>  			goto out;
>  		}
>  
> -		ret = devm_add_action_or_reset(cdev, k3_release_tsp, kproc->tsp);
> +		ret = devm_add_action_or_reset(cdev, k3_release_tsp, kproc->tsc);
>  		if (ret)
>  			goto out;
>  	}
> diff --git a/drivers/remoteproc/ti_sci_ctrl.h b/drivers/remoteproc/ti_sci_ctrl.h
> new file mode 100644
> index 000000000000..b148b04f9e67
> --- /dev/null
> +++ b/drivers/remoteproc/ti_sci_ctrl.h
> @@ -0,0 +1,184 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Texas Instruments TI-SCI Processor and Device Controller Helper Functions
> + *
> + * Copyright (C) 2018-2026 Texas Instruments Incorporated - https://www.ti.com/
> + *	Suman Anna <s-anna@ti.com>
> + */
> +
> +#ifndef REMOTEPROC_TI_SCI_CTRL_H
> +#define REMOTEPROC_TI_SCI_CTRL_H
> +
> +#include <linux/of.h>
> +#include <linux/soc/ti/ti_sci_protocol.h>
> +
> +/**
> + * struct ti_sci_ctrl - structure representing a remoteproc control client
> + * @sci: cached TI-SCI protocol handle
> + * @dev: cached client device pointer
> + * @dev_ops: cached TI-SCI device ops
> + * @proc_ops: cached TI-SCI proc ops
> + * @dev_id: TI-SCI device id for the consumer remoteproc device
> + * @proc_id: processor id for the consumer remoteproc device
> + * @host_id: host id to pass the control over for this consumer remoteproc
> + *	     device
> + */
> +struct ti_sci_ctrl {
> +	const struct ti_sci_handle *sci;
> +	struct device *dev;
> +	const struct ti_sci_dev_ops *dev_ops;
> +	const struct ti_sci_proc_ops *proc_ops;
> +	u32 dev_id;
> +	u8 proc_id;
> +	u8 host_id;
> +};
> +
> +static inline
> +struct ti_sci_ctrl *ti_sci_ctrl_of_get(struct device *dev,
> +				       const struct ti_sci_handle *sci)
> +{
> +	struct ti_sci_ctrl *tsc;
> +	u32 proc_ids[2];
> +	int ret;
> +
> +	tsc = devm_kzalloc(dev, sizeof(*tsc), GFP_KERNEL);

A recent tree-wide series replaced most devm_kzalloc() invokations with
devm_kzalloc_obj() - please consider to do so also here.

> +	if (!tsc)
> +		return ERR_PTR(-ENOMEM);
> +
> +	ret = of_property_read_u32(dev_of_node(dev), "ti,sci-dev-id",
> +				   &tsc->dev_id);
> +	if (ret < 0)
> +		return ERR_PTR(ret);
> +
> +	ret = of_property_read_u32_array(dev_of_node(dev), "ti,sci-proc-ids",
> +					 proc_ids, 2);
> +	if (ret < 0)
> +		return ERR_PTR(ret);
> +
> +	tsc->dev = dev;
> +	tsc->sci = sci;
> +	tsc->dev_ops = &sci->ops.dev_ops;
> +	tsc->proc_ops = &sci->ops.proc_ops;
> +	tsc->proc_id = proc_ids[0];
> +	tsc->host_id = proc_ids[1];
> +
> +	return tsc;
> +}
> +
> +/* Power-management helper functions */
> +static inline int ti_sci_ctrl_dev_is_on(struct ti_sci_ctrl *tsc, bool *r_state,
> +					bool *c_state)
> +{
> +	int ret;
> +
> +	ret = tsc->dev_ops->is_on(tsc->sci, tsc->dev_id, r_state, c_state);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci device is_on failed: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +/* Request power on to rproc */
> +static inline int ti_sci_ctrl_dev_get_device(struct ti_sci_ctrl *tsc)
> +{
> +	int ret;
> +
> +	ret = tsc->dev_ops->get_device(tsc->sci, tsc->dev_id);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci device get failed: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +/* Request power off to a rproc */
> +static inline int ti_sci_ctrl_dev_put_device(struct ti_sci_ctrl *tsc)
> +{
> +	int ret;
> +
> +	ret = tsc->dev_ops->put_device(tsc->sci, tsc->dev_id);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci device put failed: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +/* Processor control helper functions */
> +static inline int ti_sci_ctrl_proc_request(struct ti_sci_ctrl *tsc)
> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->request(tsc->sci, tsc->proc_id);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor request failed: %d\n",
> +			ret);
> +	return ret;
> +}
> +
> +static inline int ti_sci_ctrl_proc_release(struct ti_sci_ctrl *tsc)
> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->release(tsc->sci, tsc->proc_id);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor release failed: %d\n",
> +			ret);
> +	return ret;
> +}
> +
> +static inline int ti_sci_ctrl_proc_handover(struct ti_sci_ctrl *tsc)
> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->handover(tsc->sci, tsc->proc_id, tsc->host_id);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor handover of %d to %d failed: %d\n",
> +			tsc->proc_id, tsc->host_id, ret);
> +
> +	return ret;
> +}
> +
> +static inline int ti_sci_ctrl_proc_set_config(struct ti_sci_ctrl *tsc,
> +					      u64 boot_vector,
> +					 u32 cfg_set, u32 cfg_clr)

Nit: align to parentheses here.

> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->set_config(tsc->sci, tsc->proc_id, boot_vector,
> +					cfg_set, cfg_clr);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor set_config failed: %d\n",
> +			ret);
> +
> +	return ret;
> +}
> +
> +static inline int ti_sci_ctrl_proc_set_control(struct ti_sci_ctrl *tsc,
> +					       u32 ctrl_set, u32 ctrl_clr)
> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->set_control(tsc->sci, tsc->proc_id, ctrl_set,
> +					 ctrl_clr);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor set_control failed: %d\n",
> +			ret);
> +
> +	return ret;
> +}
> +
> +static inline int ti_sci_ctrl_proc_get_status(struct ti_sci_ctrl *tsc,
> +					      u64 *boot_vector, u32 *cfg_flags,
> +					 u32 *ctrl_flags, u32 *status_flags)

Nit: and here.

> +{
> +	int ret;
> +
> +	ret = tsc->proc_ops->get_status(tsc->sci, tsc->proc_id, boot_vector,
> +					cfg_flags, ctrl_flags, status_flags);
> +	if (ret)
> +		dev_err(tsc->dev, "ti-sci processor get_status failed: %d\n",
> +			ret);
> +
> +	return ret;
> +}
> +
> +#endif /* REMOTEPROC_TI_SCI_CTRL_H */
> diff --git a/drivers/remoteproc/ti_sci_proc.h b/drivers/remoteproc/ti_sci_proc.h
> deleted file mode 100644
> index f3911ce75252..000000000000
> --- a/drivers/remoteproc/ti_sci_proc.h
> +++ /dev/null
> @@ -1,130 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0-only */
> -/*
> - * Texas Instruments TI-SCI Processor Controller Helper Functions
> - *
> - * Copyright (C) 2018-2020 Texas Instruments Incorporated - https://www.ti.com/
> - *	Suman Anna <s-anna@ti.com>
> - */
> -
> -#ifndef REMOTEPROC_TI_SCI_PROC_H
> -#define REMOTEPROC_TI_SCI_PROC_H
> -
> -#include <linux/soc/ti/ti_sci_protocol.h>
> -
> -/**
> - * struct ti_sci_proc - structure representing a processor control client
> - * @sci: cached TI-SCI protocol handle
> - * @ops: cached TI-SCI proc ops
> - * @dev: cached client device pointer
> - * @proc_id: processor id for the consumer remoteproc device
> - * @host_id: host id to pass the control over for this consumer remoteproc
> - *	     device
> - */
> -struct ti_sci_proc {
> -	const struct ti_sci_handle *sci;
> -	const struct ti_sci_proc_ops *ops;
> -	struct device *dev;
> -	u8 proc_id;
> -	u8 host_id;
> -};
> -
> -static inline
> -struct ti_sci_proc *ti_sci_proc_of_get_tsp(struct device *dev,
> -					   const struct ti_sci_handle *sci)
> -{
> -	struct ti_sci_proc *tsp;
> -	u32 temp[2];
> -	int ret;
> -
> -	ret = of_property_read_u32_array(dev_of_node(dev), "ti,sci-proc-ids",
> -					 temp, 2);
> -	if (ret < 0)
> -		return ERR_PTR(ret);
> -
> -	tsp = devm_kzalloc(dev, sizeof(*tsp), GFP_KERNEL);
> -	if (!tsp)
> -		return ERR_PTR(-ENOMEM);
> -
> -	tsp->dev = dev;
> -	tsp->sci = sci;
> -	tsp->ops = &sci->ops.proc_ops;
> -	tsp->proc_id = temp[0];
> -	tsp->host_id = temp[1];
> -
> -	return tsp;
> -}
> -
> -static inline int ti_sci_proc_request(struct ti_sci_proc *tsp)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->request(tsp->sci, tsp->proc_id);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor request failed: %d\n",
> -			ret);
> -	return ret;
> -}
> -
> -static inline int ti_sci_proc_release(struct ti_sci_proc *tsp)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->release(tsp->sci, tsp->proc_id);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor release failed: %d\n",
> -			ret);
> -	return ret;
> -}
> -
> -static inline int ti_sci_proc_handover(struct ti_sci_proc *tsp)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->handover(tsp->sci, tsp->proc_id, tsp->host_id);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor handover of %d to %d failed: %d\n",
> -			tsp->proc_id, tsp->host_id, ret);
> -	return ret;
> -}
> -
> -static inline int ti_sci_proc_set_config(struct ti_sci_proc *tsp,
> -					 u64 boot_vector,
> -					 u32 cfg_set, u32 cfg_clr)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->set_config(tsp->sci, tsp->proc_id, boot_vector,
> -				   cfg_set, cfg_clr);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor set_config failed: %d\n",
> -			ret);
> -	return ret;
> -}
> -
> -static inline int ti_sci_proc_set_control(struct ti_sci_proc *tsp,
> -					  u32 ctrl_set, u32 ctrl_clr)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->set_control(tsp->sci, tsp->proc_id, ctrl_set, ctrl_clr);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor set_control failed: %d\n",
> -			ret);
> -	return ret;
> -}
> -
> -static inline int ti_sci_proc_get_status(struct ti_sci_proc *tsp,
> -					 u64 *boot_vector, u32 *cfg_flags,
> -					 u32 *ctrl_flags, u32 *status_flags)
> -{
> -	int ret;
> -
> -	ret = tsp->ops->get_status(tsp->sci, tsp->proc_id, boot_vector,
> -				   cfg_flags, ctrl_flags, status_flags);
> -	if (ret)
> -		dev_err(tsp->dev, "ti-sci processor get_status failed: %d\n",
> -			ret);
> -	return ret;
> -}
> -
> -#endif /* REMOTEPROC_TI_SCI_PROC_H */

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
