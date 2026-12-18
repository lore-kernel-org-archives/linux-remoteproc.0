Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588881;
	b=dmK1KXYkmrwgZTBftF77TKH28fLtEH9YBBtH0y0d8b7jWXX3vwQLrUBFgXqxFfv1FQKO
	 XWPfmyXHmp4AlINnp2mdqT/UDp8qLOWtRznsncdngUJgY47zeNHZJS+TlxvubsjncdhY4
	 dGdIs5hATWvRXev4fvUD1KJ1BX3DesgsgbKbtX6MyjySTumIRoCOl0ZgOf5z8AhQtEFqE
	 n1a8CAgHSw26cqNEn+voEIySdB6pwXl4fzYZxBtxjB5bl+9ejNhpWqI1yNiTFeKfINaIy
	 G3ftpFA7VznP5kHOl1hwEGnig/cGG2KwRMHdJPadDjx9+cQOFutNcU7K0yuG7ArwYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588881;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J8cNTO4joyBKk/7nfmOWVbb6zg3diWFw31VDc/2C7u0=;
	b=AxadIl6Hx2mmF2ivdg3wrgp66HqhjucuJXGr+GxWwJipN8X8k4LP+5+OqvpCNS1uvxc1
	 g7HxDdekR1V1zYxn/bSiI873ATDGDIn4o6Ox7nGOkhEU9E2OOYWG0BX0JxiIUfLsdtcre
	 H62+tX57GPiGgdajXbvmmushb/osl9ot459f/y0e5HgbuqdRQkqiWHUCAuQPwMvlVC/W7
	 uic2ft44l9nYjxOiP8KTpVJwC8VtjrxxGhA6X5E03ndzdW7Xd8tVy0nBhQu2VlbN396iH
	 J72Li9Z4r+MKp6PHt/4EPYYHPRV35l9TWqc42h9ZW6vxknQJ2x1pxd9n68sRAUQLjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsXHZRCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCFF606A32E;
	Fri, 18 Dec 2026 10:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsXHZRCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DE71F000D9;
	Fri, 18 Dec 2026 10:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588880;
	bh=J8cNTO4joyBKk/7nfmOWVbb6zg3diWFw31VDc/2C7u0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fsXHZRCdiM0FYDmuU5b2vYkTmt72tHT+upvkuNnAEJs3/rQdKUgPjr7L3eHoFzx1E
	 qZJetpuB9m6uMQuFU1RPrhb0gvi0jANIsrYuiPN1uUhP8/s5Z4xYbUqdIC1hVyIqOd
	 Hy3b0jfqv7wX29eZEVMM3Grw0gEL1eqlOsJM3vj2EQlINjGeMBr1mti6sLaQDJZtFV
	 bcmmaAbip9rDbet6+eJIhKbUTLSrI1csBJiNZNJxjmkIxm1NlUUV5ZxkF03NrrrGSh
	 QN4yZtT11Fg4HfHqaITLs5SMn3oBpUKjWbp4qQtCuouCyH2V3gf0P7aCbSP3cBC20d
	 m4CAYU2GF67gA==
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
Subject: Re: [PATCH v24 4/6] remoteproc: Add TEE support
From: Sumit Garg <sumit.garg@kernel.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@foss.st.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
References: <20261211-rproc_tee_v23-b4-v24-0-d447103b16aa@foss.st.com>
 <20261211-rproc_tee_v23-b4-v24-4-d447103b16aa@foss.st.com>
Date: Fri, 18 Dec 2026 15:44:32 +0530
Message-Id: <179758887244.13118.8596350418937951977.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=29387;
 i=sumit.garg@kernel.org; h=from:subject:message-id;
 bh=GU9zg+Ad/69U7m43KLZCwgiuZjeBeK1POU+8+DAKOi0=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJV2bt9W2tF+ueYh5lVizbUVImtmdR56MQ+jaPuX7Tb0
 yZw+D7rKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgImcUWVk+CNiECHyhlOqdWX5
 goePK39m1frvaAvNkmzkEbTbtWi1NcM/zcKygPOhOzZenuytvee80kXLjI8q6VZBX8Wzm3967/R
 hBQA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> Add a remoteproc TEE (Trusted Execution Environment) driver that will be
> probed by the TEE bus. If the associated Trusted application is supported
> on the secure part, this driver offers a client interface to load firmware
> by the secure part.
> This firmware could be authenticated by the secure trusted application.
> 
> A specificity of the implementation is that the firmware has to be
> authenticated and optionally decrypted to access the resource table.
> 
> Consequently, the boot sequence is:
> 
> 1) rproc_parse_fw --> rproc_tee_parse_fw
>    remoteproc TEE:
>    - Requests the TEE application to authenticate and load the firmware
>      in the remote processor memories.
>    - Requests the TEE application for the address of the resource table.
>    - Creates a copy of the resource table stored in rproc->cached_table.
> 
> 2) rproc_load_segments --> rproc_tee_load_fw
>    remoteproc TEE:
>    - Requests the TEE application to load the firmware. Nothing is done
>      at the TEE application as the firmware is already loaded.
>    - In case of recovery, the TEE application has to reload the firmware.
> 
> 3) rproc_tee_find_loaded_rsc_table
>    remoteproc TEE requests the TEE application for the address of the
>    resource table.
> 
> 4) rproc_start --> rproc_tee_start
>    - Requests the TEE application to start the remote processor.
> 
> The shutdown sequence is:
> 
> 5) rproc_stop --> rproc_tee_stop
>    - Requests the TEE application to stop the remote processor.
> 
> 6) rproc_tee_release_fw
>    This function is used to request the TEE application to perform actions
>    to return to the initial state on stop or on error during the boot
>    sequence.
> 
> Signed-off-by: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
>
> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
> index 70dec8c3fe4e..dfab4fb2c5ee 100644
> --- a/drivers/remoteproc/Kconfig
> +++ b/drivers/remoteproc/Kconfig
> @@ -32,6 +32,16 @@ config AMD_MBV_BRAM_REMOTEPROC
>  
>  	  If unsure, say N.
>  
> +config REMOTEPROC_TEE
> +	tristate "Remoteproc support by a TEE application"
> +	depends on OPTEE
> +	help
> +	  Support a remote processor that is managed by an application running in a Trusted
> +	  Execution Environment (TEE). This application is responsible for loading the remote
> +	  processor firmware image and managing its lifecycle.
> +
> +	  It's safe to say N if the remote processor is not managed by a TEE.
> +
>  config IMX_REMOTEPROC
>  	tristate "i.MX remoteproc support"
>  	depends on ARCH_MXC
> @@ -326,6 +336,7 @@ config ST_SLIM_REMOTEPROC
>  config STM32_RPROC
>  	tristate "STM32 remoteproc support"
>  	depends on ARCH_STM32 || COMPILE_TEST
> +	depends on REMOTEPROC_TEE || !REMOTEPROC_TEE
>  	select MAILBOX
>  	help
>  	  Say y here to support STM32 MCU processors via the
> diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
> index 689686de0d41..fb72038d0274 100644
> --- a/drivers/remoteproc/Makefile
> +++ b/drivers/remoteproc/Makefile
> @@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
>  remoteproc-y				+= remoteproc_virtio.o
>  remoteproc-y				+= remoteproc_elf_loader.o
>  obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
> +obj-$(CONFIG_REMOTEPROC_TEE)		+= remoteproc_tee.o
>  obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
>  obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
>  obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
> diff --git a/drivers/remoteproc/remoteproc_tee.c b/drivers/remoteproc/remoteproc_tee.c
> new file mode 100644
> index 000000000000..a9e9cdb7f657
> --- /dev/null
> +++ b/drivers/remoteproc/remoteproc_tee.c
> @@ -0,0 +1,773 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (C) STMicroelectronics 2025
> + * Author: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> + */
> +
> +#include <linux/firmware.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/mutex.h>
> +#include <linux/remoteproc.h>
> +#include <linux/remoteproc_tee.h>
> +#include <linux/slab.h>
> +#include <linux/tee_drv.h>
> +
> +#include "remoteproc_internal.h"
> +
> +#define MAX_TEE_PARAM_ARRAY_MEMBER	4
> +
> +/*
> + * Authentication and load of the firmware image in the remote processor
> + * memories by the TEE. After this step the firmware is installed in destination
> + * memories, which can then be locked to prevent access by Linux.
> + *
> + * [in]  params[0].value.a: remote processor identifier
> + * [in]  params[1].memref:  buffer containing a temporary copy of the signed
> + *			    image to load.
> + */
> +#define TA_RPROC_CMD_LOAD_FW		1
> +
> +/*
> + * Start the remote processor by the TEE
> + *
> + * [in]  params[0].value.a: remote processor identifier
> + */
> +#define TA_RPROC_CMD_START		2
> +
> +/*
> + * Stop the remote processor by the TEE
> + *
> + * [in]  params[0].value.a: remote processor identifier
> + */
> +#define TA_RPROC_CMD_STOP		3
> +
> +/*
> + * Return the address of the resource table, or 0 if not found.
> + *
> + * [in]  params[0].value.a: remote processor identifier
> + * [out] params[1].value.a: 32bit LSB resource table memory address
> + * [out] params[1].value.b: 32bit MSB resource table memory address
> + * [out] params[2].value.a: 32bit LSB resource table memory size
> + * [out] params[2].value.b: 32bit MSB resource table memory size
> + */
> +#define TA_RPROC_CMD_GET_RSC_TABLE	4
> +
> +/*
> + * Release remote processor firmware images and associated resources.
> + * This command should be used in case an error occurs between the loading of
> + * the firmware images (TA_RPROC_CMD_LOAD_FW) and the starting of the remote
> + * processor (TA_RPROC_CMD_START) or after stopping the remote processor
> + * to release associated resources (TA_RPROC_CMD_STOP).
> + *
> + * [in]  params[0].value.a: remote processor identifier
> + */
> +#define TA_RPROC_CMD_RELEASE_FW		6
> +
> +/**
> + * struct rproc_tee_context - Global TEE backend context
> + * @rproc_list: List of registered TEE-backed remoteprocs
> + * @tee_ctx:    TEE context handle
> + * @dev:        TEE client device
> + */
> +struct rproc_tee_context {
> +	struct list_head	rproc_list;
> +	struct tee_context	*tee_ctx;
> +	struct device		*dev;
> +};
> +
> +/**
> + * struct rproc_tee - TEE remoteproc structure
> + * @node:       Reference in global list
> + * @rproc:      Remoteproc reference
> + * @rproc_id:   remote processor identifier
> + * @session_id: TEE session identifier
> + * @session_open: true until the TEE session is closed
> + */
> +struct rproc_tee {
> +	struct list_head node;
> +	struct rproc *rproc;
> +	u32 rproc_id;
> +	u32 session_id;
> +	bool session_open;
> +};
> +
> +static struct rproc_tee_context rproc_tee_ctx = {
> +	.rproc_list = LIST_HEAD_INIT(rproc_tee_ctx.rproc_list),
> +};
> +
> +static DEFINE_MUTEX(ctx_lock); /* Protects concurrent manipulations of the rproc_tee_ctx*/
> +
> +static struct rproc_tee *rproc_to_trproc(struct rproc *rproc)
> +{
> +	struct rproc_tee *trproc;
> +
> +	lockdep_assert_held(&ctx_lock);
> +
> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
> +		if (trproc->rproc == rproc)
> +			return trproc;
> +	}
> +
> +	return NULL;
> +}
> +
> +static void rproc_tee_prepare_args(struct rproc_tee *trproc, int cmd,
> +				   struct tee_ioctl_invoke_arg *arg,
> +				   struct tee_param *param,
> +				   unsigned int num_params)
> +{
> +	memset(arg, 0, sizeof(*arg));
> +	memset(param, 0, MAX_TEE_PARAM_ARRAY_MEMBER * sizeof(*param));
> +
> +	arg->func = cmd;
> +	arg->session = trproc->session_id;
> +	arg->num_params = num_params + 1;
> +
> +	param[0] = (struct tee_param) {
> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
> +		.u.value.a = trproc->rproc_id,
> +	};
> +}
> +
> +static int rproc_tee_sanity_check(struct device_node *tee_np)
> +{
> +	/* Only OP-TEE implements the remoteproc TA today */
> +	if (!of_device_is_compatible(tee_np, "linaro,optee-tz"))
> +		return -EINVAL;
> +
> +	/* Backend not probed yet */
> +	if (!rproc_tee_ctx.dev)
> +		return -EPROBE_DEFER;
> +
> +	return 0;
> +}
> +
> +/**
> + * rproc_tee_release_fw() - Release the firmware for a TEE-based remote processor
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + *
> + * This function invokes the TA_RPROC_CMD_RELEASE_FW TEE client function to
> + * release the firmware. It should only be called when the remoteproc state is
> + * RPROC_OFFLINE or RPROC_DETACHED. The function requests the TEE remoteproc
> + * application to release the firmware loaded by rproc_tee_load_fw().
> + * If the firmware release is skipped, the TA would keep the previous firmware
> + * loaded.
> + *
> + * The request is ignored if the rproc state is RPROC_DETACHED as the remote
> + * processor is still running.
> + */
> +void rproc_tee_release_fw(struct rproc *rproc)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	int ret;
> +
> +	mutex_lock(&ctx_lock);
> +	if (!rproc_tee_ctx.dev) {
> +		dev_err(&rproc->dev, "no device available\n");
> +		goto out;
> +	}
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		dev_err(rproc_tee_ctx.dev, "no trproc available\n");
> +		goto out;
> +	}
> +
> +	/*
> +	 * If the remote processor state is RPROC_DETACHED, just ignore the
> +	 * request, as the remote processor is still running.
> +	 */
> +	if (rproc->state == RPROC_DETACHED)
> +		goto out;
> +
> +	if (rproc->state != RPROC_OFFLINE) {
> +		dev_err(rproc_tee_ctx.dev, "unexpected rproc state: %d\n", rproc->state);
> +		goto out;
> +	}
> +
> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_RELEASE_FW, &arg, param, 0);
> +
> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> +	if (ret < 0 || arg.ret != 0) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"TA_RPROC_CMD_RELEASE_FW invoke failed TEE err: %#x, ret:%d\n",
> +			arg.ret, ret);
> +	}
> +
> +out:
> +	mutex_unlock(&ctx_lock);
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_release_fw);
> +
> +/**
> + * rproc_tee_load_fw() - Load firmware from TEE application
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + * @fw: Pointer to the firmware structure containing the firmware data and size
> + *
> + * This function invokes the TA_RPROC_CMD_LOAD_FW TEE client function to load
> + * the firmware. It registers the fw->data as a shared memory region with the
> + * TEE, and requests the TEE to load the firmware. This function can be called
> + * twice during the remote processor boot: first by rproc_tee_parse_fw() to
> + * access the resource table, then through the rproc load() operation. The
> + * TEE application ignores the second request if the firmware is already
> + * loaded.
> + *
> + * Return: 0 on success, or an error code on failure
> + */
> +int rproc_tee_load_fw(struct rproc *rproc, const struct firmware *fw)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	struct tee_shm *fw_shm;
> +	int ret;
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;
> +
> +	if (!rproc_tee_ctx.dev) {
> +		ret = -ENODEV;
> +		goto out;
> +	}
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	fw_shm = tee_shm_register_kernel_buf(rproc_tee_ctx.tee_ctx, (void *)fw->data, fw->size);
> +	if (IS_ERR(fw_shm)) {
> +		ret = PTR_ERR(fw_shm);
> +		goto out;
> +	}
> +
> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_LOAD_FW, &arg, param, 1);
> +
> +	/* Provide the address of the firmware image */
> +	param[1] = (struct tee_param) {
> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INPUT,
> +		.u.memref = {
> +			.shm = fw_shm,
> +			.size = fw->size,
> +			.shm_offs = 0,
> +		},
> +	};
> +
> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> +	if (ret < 0 || arg.ret != 0) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"TA_RPROC_CMD_LOAD_FW invoke failed TEE err: %#x, ret:%d\n",
> +			arg.ret, ret);
> +		if (!ret)
> +			ret = -EIO;
> +	}
> +
> +	tee_shm_free(fw_shm);
> +
> +out:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_load_fw);
> +
> +static int rproc_tee_get_loaded_rsc_table(struct rproc *rproc, phys_addr_t *rsc_pa,
> +					  size_t *table_sz)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	u64 pa, size;
> +	int ret;
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;
> +
> +	if (!rproc_tee_ctx.dev) {
> +		ret = -ENODEV;
> +		goto out;
> +	}
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_GET_RSC_TABLE, &arg, param, 2);
> +
> +	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
> +	param[2].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
> +
> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> +	if (ret < 0 || arg.ret != 0) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"TA_RPROC_CMD_GET_RSC_TABLE invoke failed TEE err: %#x, ret:%d\n",
> +			arg.ret, ret);
> +		if (!ret)
> +			ret = -EIO;
> +		goto out;
> +	}
> +
> +	/* The TA returns each value as two 32-bit words (LSB in a, MSB in b) */
> +	pa = (param[1].u.value.b << 32) | lower_32_bits(param[1].u.value.a);
> +	size = (param[2].u.value.b << 32) | lower_32_bits(param[2].u.value.a);
> +
> +	if (!size) {
> +		*rsc_pa = 0;
> +		*table_sz = 0;
> +		goto out;
> +	}
> +
> +	/* Reject values the kernel cannot represent instead of truncating them */
> +	if (!rproc_u64_fit_in_size_t(size) || pa > PHYS_ADDR_MAX) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"invalid resource table %#llx+%#llx\n", pa, size);
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	*rsc_pa = pa;
> +	*table_sz = size;
> +
> +out:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +
> +/**
> + * rproc_tee_parse_fw() - Get the resource table from TEE application
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + * @fw: Pointer to the firmware structure containing the firmware data and size
> + *
> + * This function retrieves the loaded resource table and creates a cached_table
> + * copy. Since the firmware image is signed and potentially encrypted, the
> + * firmware must be loaded first to access the loaded resource table.
> + *
> + * Return: 0 on success, or an error code on failure
> + */
> +int rproc_tee_parse_fw(struct rproc *rproc, const struct firmware *fw)
> +{
> +	phys_addr_t rsc_table;
> +	void *rsc_va;
> +	size_t table_sz;
> +	int ret;
> +
> +	if (!rproc)
> +		return -EINVAL;
> +
> +	/* We need first to Load the firmware, to be able to get the resource table. */
> +	ret = rproc_tee_load_fw(rproc, fw);
> +	if (ret)
> +		return ret;
> +
> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
> +	if (ret)
> +		goto release_fw;
> +
> +	/* A missing resource table is valid for some firmware images. */
> +	if (!table_sz) {
> +		rproc->table_ptr = NULL;
> +		rproc->table_sz = 0;
> +		return 0;
> +	}
> +
> +	/*
> +	 * We assume here that the memory mapping is the same between the TEE
> +	 * and Linux kernel contexts. Else a new TEE remoteproc service could be
> +	 * needed to get a copy of the resource table.
> +	 */
> +	rsc_va = memremap(rsc_table, table_sz, MEMREMAP_WC);
> +	if (!rsc_va) {
> +		dev_err(rproc_tee_ctx.dev, "Unable to map memory region: %pa+%zx\n",
> +			&rsc_table, table_sz);
> +		ret = -ENOMEM;
> +		goto release_fw;
> +	}
> +
> +	/*
> +	 * Create a copy of the resource table to have the same behavior as the
> +	 * ELF loader. This cached table will be used by the remoteproc core
> +	 * after the remoteproc stops to free resources and for crash recovery
> +	 * to reapply the settings.
> +	 * The cached table will be freed by the remoteproc core.
> +	 */
> +	rproc->cached_table = kmemdup(rsc_va, table_sz, GFP_KERNEL);
> +	memunmap(rsc_va);
> +
> +	if (!rproc->cached_table) {
> +		ret = -ENOMEM;
> +		goto release_fw;
> +	}
> +
> +	rproc->table_ptr = rproc->cached_table;
> +	rproc->table_sz = table_sz;
> +
> +	return 0;
> +
> +release_fw:
> +	rproc_tee_release_fw(rproc);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_parse_fw);
> +
> +/**
> + * rproc_tee_find_loaded_rsc_table() - Find the loaded resource table loaded by
> + *				       the TEE application
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + * @fw: Pointer to the firmware structure containing the firmware data and size
> + *
> + * This function retrieves the physical address and size of the resource table
> + * loaded by the TEE application.
> + *
> + * Return: pointer to the resource table if found, or NULL if not found or size
> + * is 0
> + */
> +struct resource_table *rproc_tee_find_loaded_rsc_table(struct rproc *rproc,
> +						       const struct firmware *fw)
> +{
> +	phys_addr_t rsc_table;
> +	size_t table_sz;
> +	int ret;
> +
> +	ret = rproc_tee_get_loaded_rsc_table(rproc, &rsc_table, &table_sz);
> +	if (ret)
> +		return NULL;
> +
> +	rproc->table_sz = table_sz;
> +	if (!table_sz)
> +		return NULL;
> +
> +	/*
> +	 * At this step the memory area that contains the resource table should
> +	 * have been registered by the remote proc platform driver and allocated
> +	 * by rproc_alloc_registered_carveouts().
> +	 */
> +	return rproc_pa_to_va(rproc, rsc_table, table_sz, NULL);
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_find_loaded_rsc_table);
> +
> +/**
> + * rproc_tee_start() - Request the TEE application to start the remote processor
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + *
> + * This function invokes the TA_RPROC_CMD_START command to start the remote
> + * processor.
> + *
> + * Return: 0 on success, negative errno on failure
> + */
> +int rproc_tee_start(struct rproc *rproc)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	int ret;
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;
> +
> +	if (!rproc_tee_ctx.dev) {
> +		ret = -ENODEV;
> +		goto out;
> +	}
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_START, &arg, param, 0);

This all can rather be simplified with a common helper, the locking,
device check, trproc lookup, invoke and error handling is repeated for
every TA command here. Something like:

static int rproc_tee_invoke(struct rproc *rproc, u32 cmd,
			    struct tee_param *param, unsigned int num_params)
{
	struct tee_ioctl_invoke_arg arg = {};
	struct rproc_tee *trproc;
	int ret;

	lockdep_assert_held(&ctx_lock);

	if (!rproc_tee_ctx.dev)
		return -ENODEV;

	trproc = rproc_to_trproc(rproc);
	if (!trproc)
		return -EINVAL;

	arg.func = cmd;
	arg.session = trproc->session_id;
	arg.num_params = num_params;
	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT;
	param[0].u.value.a = trproc->rproc_id;

	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
	if (ret < 0 || arg.ret) {
		dev_err(rproc_tee_ctx.dev, "TA cmd %u failed, TEE err: %#x, ret: %d\n",
			cmd, arg.ret, ret);
		return ret ?: -EIO;
	}

	eturn 0;
}

int rproc_tee_start(struct rproc *rproc)
{
	struct tee_param param[1] = {};

	guard(mutex)(&ctx_lock);

	return rproc_tee_invoke(rproc, TA_RPROC_CMD_START, param, 1);
}

Similarly for stop, release_fw, get_rsc_table and load_fw (which just
needs to register/free the shm around it). Using guard(mutex) also
avoids the interruptible lock in the stop and release paths.

> +
> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> +	if (ret < 0 || arg.ret != 0) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"TA_RPROC_CMD_START invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
> +		if (!ret)
> +			ret = -EIO;
> +	}
> +
> +out:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_start);
> +
> +/**
> + * rproc_tee_stop() - Request the TEE application to stop the remote processor
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + *
> + * This function invokes the TA_RPROC_CMD_STOP command to stop the remote
> + * processor.
> + *
> + * Return: 0 on success, negative errno on failure
> + */
> +int rproc_tee_stop(struct rproc *rproc)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	struct rproc_tee *trproc;
> +	struct tee_ioctl_invoke_arg arg;
> +	int ret;
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;
> +
> +	if (!rproc_tee_ctx.dev) {
> +		ret = -ENODEV;
> +		goto out;
> +	}
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
> +	rproc_tee_prepare_args(trproc, TA_RPROC_CMD_STOP, &arg, param, 0);
> +
> +	ret = tee_client_invoke_func(rproc_tee_ctx.tee_ctx, &arg, param);
> +	if (ret < 0 || arg.ret != 0) {
> +		dev_err(rproc_tee_ctx.dev,
> +			"TA_RPROC_CMD_STOP invoke failed TEE err: %#x, ret:%d\n", arg.ret, ret);
> +		if (!ret)
> +			ret = -EIO;
> +	}
> +
> +out:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_stop);
> +
> +/**
> + * rproc_tee_register() - Register a remote processor controlled by the TEE application
> + * @dev: Client rproc device
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + * @tee_phandle: Backend phandle args (np + 1 cell: rproc_id)
> + *
> + * The phandle must point to the TEE firmware node.
> + *
> + * Return: 0 on success or a negative error code.
> + */
> +int rproc_tee_register(struct device *dev, struct rproc *rproc,
> +		       const struct of_phandle_args *tee_phandle)
> +{
> +	struct tee_param param[MAX_TEE_PARAM_ARRAY_MEMBER];
> +	unsigned int rproc_id;
> +	struct device_node *tee_np;
> +	struct tee_ioctl_open_session_arg sess_arg;
> +	struct tee_client_device *tee_device;
> +	struct device_link *link;
> +	struct rproc_tee *trproc;
> +	int ret;
> +
> +	if (!tee_phandle || !tee_phandle->np || tee_phandle->args_count < 1)
> +		return -EINVAL;
> +
> +	rproc_id = tee_phandle->args[0];
> +	tee_np = tee_phandle->np;
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		return ret;
> +
> +	ret = rproc_tee_sanity_check(tee_np);
> +	if (ret)
> +		goto out;
> +
> +	trproc = kzalloc_obj(*trproc);
> +	if (!trproc) {
> +		ret = -ENOMEM;
> +		goto out;
> +	}
> +
> +	tee_device = to_tee_client_device(rproc_tee_ctx.dev);
> +	memset(&sess_arg, 0, sizeof(sess_arg));
> +	memcpy(sess_arg.uuid, tee_device->id.uuid.b, TEE_IOCTL_UUID_LEN);
> +
> +	sess_arg.clnt_login = TEE_IOCTL_LOGIN_REE_KERNEL;
> +	sess_arg.num_params = 1;
> +
> +	param[0] = (struct tee_param) {
> +		.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_INPUT,
> +		.u.value.a = rproc_id,
> +	};
> +
> +	ret = tee_client_open_session(rproc_tee_ctx.tee_ctx, &sess_arg, param);
> +	if (ret < 0 || sess_arg.ret != 0) {
> +		dev_err(dev, "tee_client_open_session failed, err: %#x\n",
> +			sess_arg.ret);
> +		if (!ret)
> +			ret = -EINVAL;
> +		goto free_trproc;
> +	}
> +
> +	trproc->rproc_id = rproc_id;
> +	trproc->session_id = sess_arg.session;
> +	trproc->session_open = true;
> +	trproc->rproc = rproc;
> +
> +	/* Create device link between the rproc device and the TEE device */
> +	link = device_link_add(dev, rproc_tee_ctx.dev,
> +			       DL_FLAG_AUTOREMOVE_CONSUMER);
> +	if (!link) {
> +		ret = -ENOMEM;
> +		goto close_tee;
> +	}
> +
> +	list_add(&trproc->node, &rproc_tee_ctx.rproc_list);
> +	mutex_unlock(&ctx_lock);
> +
> +	ret = rproc_add(rproc);
> +	if (ret)
> +		goto del_trproc;
> +
> +	return 0;
> +
> +del_trproc:
> +	mutex_lock(&ctx_lock);
> +	list_del(&trproc->node);
> +close_tee:
> +	/* The backend may have been removed while ctx_lock was released */
> +	if (trproc->session_open &&
> +	    tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id))
> +		dev_err(dev, "tee_client_close_session failed\n");
> +free_trproc:
> +	kfree(trproc);
> +out:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_register);
> +
> +/**
> + * rproc_tee_unregister - Unregister a remote processor controlled by the TEE
> + *                        application.
> + * @dev: Pointer to client rproc device
> + * @rproc: Pointer to the struct rproc representing the remote processor
> + *
> + * This function unregisters a remote processor previously registered by the
> + * rproc_tee_register() function.
> + *
> + * Return: Returns 0 on success, or an error code on failure
> + */
> +int rproc_tee_unregister(struct device *dev, struct rproc *rproc)
> +{
> +	struct rproc_tee *trproc;
> +	int ret = 0;
> +
> +	/*
> +	 * Always unregister the rproc: the caller frees it afterwards. ctx_lock
> +	 * must not be held, stopping the remote processor calls the TEE ops.
> +	 */
> +	rproc_del(rproc);
> +
> +	mutex_lock(&ctx_lock);
> +
> +	trproc = rproc_to_trproc(rproc);
> +	if (!trproc) {
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	/* The backend may have been removed while ctx_lock was released */
> +	if (trproc->session_open) {
> +		ret = tee_client_close_session(rproc_tee_ctx.tee_ctx,
> +					       trproc->session_id);
> +		if (ret < 0)
> +			dev_err(dev, "tee_client_close_session failed, err: %d\n",
> +				ret);
> +	}
> +
> +	list_del(&trproc->node);
> +	kfree(trproc);
> +
> +out_unlock:
> +	mutex_unlock(&ctx_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(rproc_tee_unregister);
> +
> +static int rproc_tee_ctx_match(struct tee_ioctl_version_data *ver,
> +			       const void *data)
> +{
> +	/* Today we support only OP-TEE; could be extended to other TEEs */
> +	return ver->impl_id == TEE_IMPL_ID_OPTEE;
> +}
> +
> +static const struct tee_client_device_id rproc_tee_id_table[] = {
> +	{UUID_INIT(0x80a4c275, 0x0a47, 0x4905, 0x82, 0x85, 0x14, 0x86, 0xa9, 0x77, 0x1a, 0x08)},
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(tee, rproc_tee_id_table);
> +
> +static int rproc_tee_probe(struct tee_client_device *tee_dev)
> +{
> +	struct device *dev = &tee_dev->dev;
> +	struct tee_context *tee_ctx;
> +	int ret;
> +
> +	/* Open context with TEE driver */
> +	tee_ctx = tee_client_open_context(NULL, rproc_tee_ctx_match, NULL, NULL);
> +	if (IS_ERR(tee_ctx))
> +		return PTR_ERR(tee_ctx);
> +
> +	ret = mutex_lock_interruptible(&ctx_lock);
> +	if (ret)
> +		goto close_ctx;
> +
> +	rproc_tee_ctx.dev = dev;
> +	rproc_tee_ctx.tee_ctx = tee_ctx;
> +
> +	mutex_unlock(&ctx_lock);
> +
> +	return 0;
> +
> +close_ctx:
> +	tee_client_close_context(tee_ctx);
> +	return ret;
> +}
> +
> +static void rproc_tee_remove(struct tee_client_device *tee_dev)
> +{
> +	struct rproc_tee *trproc;
> +
> +	mutex_lock(&ctx_lock);
> +	/*
> +	 * Remote processors still registered keep their entry, freed by
> +	 * rproc_tee_unregister(), but their session must be closed before
> +	 * the TEE context.
> +	 */
> +	list_for_each_entry(trproc, &rproc_tee_ctx.rproc_list, node) {
> +		if (!trproc->session_open)
> +			continue;
> +		tee_client_close_session(rproc_tee_ctx.tee_ctx, trproc->session_id);
> +		trproc->session_open = false;

Isn't the device link added in rproc_tee_register() already ensuring that
the remoteproc device gets unbound (calling rproc_tee_unregister()) before
the TEE device is removed? If yes then this session_open book keeping can
rather be dropped.

-Sumit

> +	}
> +	rproc_tee_ctx.dev = NULL;
> +	tee_client_close_context(rproc_tee_ctx.tee_ctx);
> +	rproc_tee_ctx.tee_ctx = NULL;
> +	mutex_unlock(&ctx_lock);
> +}
> +
> +static struct tee_client_driver rproc_tee_fw_driver = {
> +	.id_table	= rproc_tee_id_table,
> +	.probe		= rproc_tee_probe,
> +	.remove		= rproc_tee_remove,
> +	.driver		= {
> +		.name		= KBUILD_MODNAME,
> +	},
> +};
> +
> +module_tee_client_driver(rproc_tee_fw_driver);
> +
> +MODULE_DESCRIPTION("remote processor TEE module");
> +MODULE_LICENSE("GPL");
> diff --git a/include/linux/remoteproc_tee.h b/include/linux/remoteproc_tee.h
> new file mode 100644
> index 000000000000..4d8e7df8f15e
> --- /dev/null
> +++ b/include/linux/remoteproc_tee.h
> @@ -0,0 +1,88 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * Copyright(c) 2025 STMicroelectronics
> + */
> +
> +#ifndef REMOTEPROC_TEE_H
> +#define REMOTEPROC_TEE_H
> +
> +#include <linux/tee_drv.h>

nit: tee_drv.h isn't needed in this header.

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
